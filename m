Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962433;
	b=vfCNehD25KgIziP46ovyhAfsu9/eRC7L6eGnq2UkdbmAkVxqfom1nmPbuvYqFVfSZTVr
	 +Ak2IB1l2Ec4+rQI/zM4V5TuRFVKoLOWgQ6nBHWJ+X0YeIl5xvdzd5QQec28BOBxe8DlX
	 Wt4hDb0wTLxYZtdwUdM71YNnuAakIghZThaBY8trMaA2EZiq+nEvhIE0ML8zLkA4dEfOY
	 NPBgzs6N37KyJe23fw1ymfORxOatALaIF6+LqS+arO1JIqOwZAZlZDV0eHYf+Re33Ww0P
	 D6odD1Z4YXFibBtOMJkjISNzCxlEWLB3xgRaOfG4Z/qGrK7F5o3FsJzd1kL1dFvobpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962433;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=YRWNuTH+wY5v9yUVcIHIjjVp6oB0pNVKpRtjy07isfk=;
	b=m06M7pOxtSnVablMYYNqctKIpkAyvk7scxNFXSLZfeYZi031iu1sMGQaHaj3aUbKZxlP
	 YZz/8xpojSewKaQSOpbhf0rfvjwKyBif2C0NjSKq9bBst4l5dEHU2abWJzd03hjQnYwZO
	 kZ5SgIY7OIHvis5ys/vp40xffZVHZ5kQ17JQ+X17FveMFMxtbGXKi4m+qtRR+UD5foZyq
	 8oikhZ4EYQl3jKxgJpIM552eS5sPpJQBHQxMWRBVfSTlHkDZMG9u4tmX+VJqsmJy5mOut
	 /Sn4WMdxGdZnF+USdricxVShq9J0wpHhSE9OKDzehj7EBywKezFydRoseFGK8T6yoqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Shem6jX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608DC606A691;
	Tue, 22 Dec 2026 18:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Shem6jX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7081F000D9;
	Tue, 22 Dec 2026 18:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962433;
	bh=YRWNuTH+wY5v9yUVcIHIjjVp6oB0pNVKpRtjy07isfk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Shem6jX9TrjZRGlX86+UqeA6VLcCyAab1QAKqnXOPVjDE8TAasGshZD/UA0pJljNP
	 E5L8HZxFXQH27Vso4i2gg3pZuEM6WmvSRHZYCNzXME8cm1cpeL6ynn3bt5yEFi/+tv
	 knq5xO+rTfRNczqLf7EgNiLxhePu1/Megdc5hGZrvNtdw0skYEZY8omoRdhMV4Kdin
	 CPONrIfm7zuNZK3x/FvQEYhyZ04go8P7vloOSqZB56S7nBb6bo0RPkhElGYvhsX6Ai
	 yfK98gGpnV7d9KxXwS2JSdpEC1DXfzlsAaU9ktDtu2RaTk0xyOENYNkx7yfqZUDIZ4
	 oF2FMdv3q+/+Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32C763808236;
	Tue, 22 Dec 2026 18:00:33 +0000 (UTC)
Subject: Re: [GIT PULL] Landlock updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219215950.957777-1-mic@digikod.net>
References: <20261219215950.957777-1-mic@digikod.net>
X-PR-Tracked-List-Id: <linux-security-module.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219215950.957777-1-mic@digikod.net>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/mic/linux.git tags/landlock-7.5-rc1
X-PR-Tracked-Commit-Id: 72f1b2f6248c1dad29624e0eee904310fce09adf
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 9cc3eaa3b1e232ba8593c4517632c1c71c3ba1a2
Message-Id: <179796243188.1050280.6470672037526000494.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:00:31 +0000
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, Christian Brauner <brauner@kernel.org>, =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>, Lee Seong Hyeon <ihopenre@gmail.com>, Tingmao Wang <m@maowtm.org>, linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 22:59:50 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/mic/linux.git tags/landlock-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/9cc3eaa3b1e232ba8593c4517632c1c71c3ba1a2

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
