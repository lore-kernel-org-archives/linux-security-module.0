Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148019;
	b=FTyYaZf/6BrhrYZBFbZNLDtnN1j9VuiHUHtq8oY5mi7buiQpVT6tfptrwgKfPVdUshbo
	 31c6yGd/O0wE+W0nLh2CQmJxq0wO/Eh2DnSu4kNIytj98mv9VwX8sZRFJ5ifbsezG+cn9
	 GPmOGHIxrDGLm71bINiE+mMHbo4MyDBUKhqRpwAkLhCK7EY1FcC68ljpA2u64CSqXqyay
	 xXt9ToyPQha/tyMcI9KHfghMJBvlqBX73w3lZnqlEPLF7JN7w6QqsadiRFGQDvdMTbbKt
	 1kee7qL+Fp6QQfNeoKTHD1vYh2mo/483RlIgxOGkm4IWbU7+rdUdMx9073V3bPB6OhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148019;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=Sgi8bhWyc+cukaHawaquHgKdzGzbP642x7jGtKYmPOs=;
	b=fiK0vuiUVaMlH0ejtFcBbdWqNVm5sddmmfd7Pwoiep99qqvMZAALrDmpTxCgukLp6dzG
	 702WfPUh+uYXDCiP91AeeoGtOgncBuFyrKj4dOf6MB7nPSeoIj0ki9x/5FbeMPj0tE0QE
	 E4IzcYiZ/YaqWRj5QNRjFh+gmFCcHeUjp7mjStArBjIxTgkisfoSe36N/Cpu/B5n9FnBW
	 mpWw0D7eopaSMXhnoOFwwhZoR1ax45OQO02ifv3xVFfTTb0cgLC+tnMEfcP7VvY6P43D7
	 5AuqITHtg79/zAmpW29TEekUPu/M4OyNhMgmtoitFVIvZ+UozKnOns32G3ZtAdWWRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dE7fAPht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D698D606A322;
	Tue,  1 Dec 2026 18:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dE7fAPht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D2971F00898;
	Tue,  1 Dec 2026 18:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148019;
	bh=Sgi8bhWyc+cukaHawaquHgKdzGzbP642x7jGtKYmPOs=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=dE7fAPhtDfTVJtbfqTjeuVy5Ux3Y+XPA+GDDiNda9/NNOjclfgPCvCarAumQL9p7C
	 nJWmOjoC0m6NZRteEQ1P3wWKV6mvDw//8RhTtoiHOafTJXwbMqTAFG7zTHnuK4Eimt
	 /9z/h4JNE4A1kTxiNr4kROE/2o9gH3CNDjQNGBHeDrqm3Ebz/hs4Vh0suuQiJ+t3Tx
	 c1/qNqWvNcmWzLX0+jWubrol/L8LImmPWiosTJSmvlfyHx/7NX6rlgkbnDwdy2IR2V
	 +Sk8UmVlcHftUUj/VcEjxGzpQPy092BeXDh/JiCJhPefjxzwU784NFmQBl0BhtbxSR
	 FiLzdZ+E3oV/g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 34647380821E;
	Tue,  1 Dec 2026 18:00:19 +0000 (UTC)
Subject: Re: [GIT PULL] lsm/lsm-pr-20261130
From: pr-tracker-bot@kernel.org
In-Reply-To: <2ba6d95e9b717b3fbf37c03009a1edcd@paul-moore.com>
References: <2ba6d95e9b717b3fbf37c03009a1edcd@paul-moore.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <2ba6d95e9b717b3fbf37c03009a1edcd@paul-moore.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git tags/lsm-pr-20261130
X-PR-Tracked-Commit-Id: 1868b4bac64325bf0059bd141d0185c0de5469c7
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 6f459d73d653ad8c9dd2051be19a4b8b0c279886
Message-Id: <179614801781.911788.4162385620616689735.pr-tracker-bot@kernel.org>
Date: Tue, 01 Dec 2026 18:00:17 +0000
To: Paul Moore <paul@paul-moore.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 30 Nov 2026 17:29:41 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git tags/lsm-pr-20261130

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/6f459d73d653ad8c9dd2051be19a4b8b0c279886

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
