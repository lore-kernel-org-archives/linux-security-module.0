Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593690;
	b=hgdJDMlJMNz+yOaFV6zxaffLmkKdxyVzi0B9tnWJMYGyWzPqQCBMx69H/WtwfOCAO666
	 6oWEjIfhRHpen32KboB23NFTgcYHSNkMyVoN0bAr0eUZjDwPEYjgqnuZiJVJ84uLJIbXZ
	 Sos8PcR9r1cnc6gmpIu+JBjNJUdAlXhAjwOzT8M/0/7fKXGeiI3Su9yp0fNycWqQh3BHV
	 MsyHJsXKI8rqKGmeXdPJsvfODffRPZ6HjKDrjXj1wmayaAgnjB62sh6eQag8J4J4Qh4Fi
	 hkuWW/B/qIHVutWYJykjfWY4S2R5RzIlMh7ruTY1WjjZan82qrKEEUS1d5zqH12IO3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593690;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=lizMW+qTpC2VI4cBFLTQcUabxnCgnDo3xEpxgWRm5WE=;
	b=H30VzmglsHQYGI3fQmB/IcmKzvwfos42cOuNMAuSsLWZDUMl0KsTFoOwy2YvYTDO0wSH
	 PHOubzZOwrH1hn1IaPbMSJfLaoZDEEFeZR0zgelvylk6ut0OoX1XkKib8EXAEimsc6gcT
	 eYLBsm0Z5G+Ta8p6FQOzo+EwD9s55vhmSQHgSPs54lf/PtJmI9IfVVyFE8zrRKpf8C/1U
	 q0djnSAIuEz2qg57LgcjNUSsMQ8MIE8ifSTgaPBPBKx/jEQ9Ye4cKRKGKB7I5H7swoKNt
	 wlJgilrWKhzz00MDEaN8Qlz+yc2cidNQUm08OT5hNhItSIG4DqPcy4Eihh+/X+ixsMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX+y7Txi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13CC606A683;
	Wed, 30 Dec 2026 01:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX+y7Txi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488951F000D9;
	Wed, 30 Dec 2026 01:21:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593690;
	bh=lizMW+qTpC2VI4cBFLTQcUabxnCgnDo3xEpxgWRm5WE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=OX+y7TxiJK68+fHh06qI9JZnhL66bSDyxKbNQkdRu0jvikWMn48Z8chWSJmK8gcIU
	 GxMwHg8kVsaIRBgisKxJR7AuScuaoxFNe8MP31VeLN6r1T6e+hvZCvixbYp+okpSS/
	 2f62leZGVxSnZPf0MX2EHGUemFeyj0tUsDnR/95jYv6vKiiAGxTKEt3R2xVoJ0iUXT
	 CiJ7oxZjqEHrgVEU698vgZuuAGyj//L+MQ76NgbBezkyiEUlyghSkdlHy745tkor2o
	 5fbBKvb5FLUHSxQyLHvK3XWhCmBVn6+Tk4ctWEKgZRD8/RjacQSruPEt9rzbWe+qBr
	 Hj3DjxqUCX9XQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D0B4380820F;
	Wed, 30 Dec 2026 01:21:30 +0000 (UTC)
Subject: Re: [GIT PULL] AppArmor bugfixes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <3d8aacc8-72ac-4554-8af1-e69bd87372e4@canonical.com>
References: <3d8aacc8-72ac-4554-8af1-e69bd87372e4@canonical.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <3d8aacc8-72ac-4554-8af1-e69bd87372e4@canonical.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jj/linux-apparmor tags/apparmor-pr-2026-12-28
X-PR-Tracked-Commit-Id: 502f7067120893dcbebbc181dd0ae3439c98520f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e182ec0160947099e3c446eddca3776cc6583c79
Message-Id: <179859368872.3146953.11255670475462423805.pr-tracker-bot@kernel.org>
Date: Wed, 30 Dec 2026 01:21:28 +0000
To: John Johansen <john.johansen@canonical.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKLM <linux-kernel@vger.kernel.org>, "open list:SECURITY SUBSYSTEM" <linux-security-module@vger.kernel.org>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 29 Dec 2026 05:21:08 -0800:

> git://git.kernel.org/pub/scm/linux/kernel/git/jj/linux-apparmor tags/apparmor-pr-2026-12-28

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e182ec0160947099e3c446eddca3776cc6583c79

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
