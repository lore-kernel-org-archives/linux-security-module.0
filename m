Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962428;
	b=2eKsLmIxlZnbAmEuzArsZmSxZ4MJ1AeS+R5B4/Ck0RBAR31idgDR12AFgHjBn5KK6VwZ
	 0qX7hcvb9kGTF7/wR/1sHqppSFcGvKAtf1mvVt/tSDdnPST/nV70jZuIZPrudWzYHjBXY
	 Zp2uiOzKEmELIUi3lu2iKbZEvfvE1k3AHoglGhBd/fP3yLByndJuDfrGCMwuuYNlXpoUM
	 RnGxj9rBCXdZ8tDszBEWmd6l2uuuDURVVTJ4oN4XmWThQI8I9YLyLRZYQhZXfGDpxFk1f
	 lpWoZprEY1/7/PX27VnFuyeLHydu97D3xmY36b4/cSkWbC3wW0CJysRUW7JPmCkXisQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962428;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=upfBZO+YJ1rvX7WmwACMr+mr+mrIoPwyI2ZnX4YLdx4=;
	b=hIGr6rmzOYIK9av61YgDEHKBwM7LcGB8mAP0QmdYV1Ta9UdBqaE9kgB03W1Tj553OZ5D
	 zn40dQRSXan9eHfIajnSuWxT76iAoS7dHpDYrc7y0xTWL97hveUC3+orv+nVpm2xZ44vB
	 NTj/ujhrfY9oqkkNOMu6P7pcVyhb5uRQmTkaJZZqZZo/vSm7Dr16oRIU1k0u7yEJPmphm
	 BjN5zfk5npAwAbYr1rWWe7Gz8ajm6TkdsRjA40q2sIIVaz7e0AocqAvZ0JWfZl3wdrAXb
	 lO7BSs+vv9JM5CX+acfrP/SDJH7Gt40T+ICIa8OqTiQJCXyBtH5kx3NcKyaAIt+uMuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0bvoovX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D42E606A686;
	Tue, 22 Dec 2026 18:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0bvoovX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF001F000DA;
	Tue, 22 Dec 2026 18:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962428;
	bh=upfBZO+YJ1rvX7WmwACMr+mr+mrIoPwyI2ZnX4YLdx4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Y0bvoovXlWtR5LmH2UAzzKo0CkzN6yH2XjLb9XajXYDygyGWufk/oLfrQNoaw47F4
	 JG8TchySqf8HePQd1j0/vPLcP+Npvs3vh3sAcPghYcz0cZNoaDA/FLyt+T70xbBXTt
	 KBBBon9Ijfp+zVatnF0HR+XEyGHT7HylmHyMIyYouNt1ptyIkcMld539gWAKydhXMd
	 YfiqPVYgCSkNCz9o66cjUuabu4D/U1bA37mj8VXRouq/uUdUMOWbnvYe6sgSy+gxxt
	 p9DIUDazvAlUS1dn44KppLBNQW0Z2oEJ6Zwsp4wyNqKsayh3lR84s7YtruwAT7iFdH
	 THScNOZ7jf64g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 329763808236;
	Tue, 22 Dec 2026 18:00:28 +0000 (UTC)
Subject: Re: [GIT PULL] lsm/lsm-pr-20261217
From: pr-tracker-bot@kernel.org
In-Reply-To: <ec0057a32056bd232a327a1635ef16c5@paul-moore.com>
References: <ec0057a32056bd232a327a1635ef16c5@paul-moore.com>
X-PR-Tracked-List-Id: <linux-security-module.vger.kernel.org>
X-PR-Tracked-Message-Id: <ec0057a32056bd232a327a1635ef16c5@paul-moore.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git tags/lsm-pr-20261217
X-PR-Tracked-Commit-Id: 187dd79656e22da60ca449d4c420ee23fe81e95e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e03c5d294ec6edbbb28d10522c58e9b72716578d
Message-Id: <179796242690.1050280.15447808433132278429.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:00:26 +0000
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

The pull request you sent on Fri, 18 Dec 2026 00:30:53 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git tags/lsm-pr-20261217

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e03c5d294ec6edbbb28d10522c58e9b72716578d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
