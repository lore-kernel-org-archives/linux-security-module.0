Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031843;
	b=oJMk+yqS74UC7LWTYFRoUTDKwPnR5XpfgevoKB6ecqTpC88DEEXwwPEfhipWrJ2cXNEh
	 DeoVc0XtSKEjcONbkpVM4l9QjVGUXx2F3nRAF9hcWJSxdl1jhg5W8yLLNnpsyBP7Jz33U
	 dJKl42OctUoisGN6CT4i8hWz9bvom6Q14PCVXIc4xcYwaJJ72jMd3ijtBqR7Wdv5yhTEP
	 9L5llNH44mk5ILCG5r6dBqpoB2FocPpdDQI5r6iEt+yv1imizZ7sEZAqY8DrRjyVy9DAM
	 7mNrPY8/lvJIYxRpIhlcV74QL4UIu8u9uTgNoo33Zp6r4wTNzrG8AGxZfyJZGhSHxJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031843;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=qBnHCQ4XbWgYGBLWgImYQdG6fs2Sd07jXH8lh3+/4oQ=;
	b=Pf7snA/1EYtsRDb94O2oNSwbe7FL2rXSLU5e0SL+EullWe7WnzdcIT6IBbVVb+7CxS5M
	 Z0NCnURa9NgbV5lI7/PJG7Jn79vHH/Y7f39F+sLpZmr704EZJkE8UEdVohnC7DBsnhB0V
	 hCrjLx6qOt9AsS6kwdEAmxw6OGWTRoFN/NO3oVQdDZChuJhoLZYp+/puEubDDMuPH22T3
	 9dkiluhY2CPvmCNOg4d95iNf2xDUbPn44WzwfsKSZ6F3Lm5UMx2tKkpM9NWsdZWjXWXv3
	 x17JGMdxxRp2wh1T0mfN+TTq/ckQ27aIL0Z13TaaT9UEK7LivwrjgMKCSoSbXuOWcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfkSpk8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC15F606A31A;
	Fri, 11 Dec 2026 23:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfkSpk8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65A9F1F01562;
	Fri, 11 Dec 2026 23:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797031843;
	bh=qBnHCQ4XbWgYGBLWgImYQdG6fs2Sd07jXH8lh3+/4oQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=LfkSpk8yBuY7nAXbtUFIXH6zgxAsBMBLSnKfVv2iVvdQlXDy0SL7f1lGWQhMukZMK
	 qXHmMQce+ZRzE868AVPeO89rIg0k2TxBvXaRPVzWzMgd174zaWBf99PHieQTRCEvZ9
	 Psv7BEyYYvBziN61dsT3mC5QahzO7G6uh90V85+HK7G2veVFPd/Q00b/75QUnN51kB
	 zKKi9T1xiDsaksc1/WMeCPEANJZmtvwsIMErSYotHUjBIOLIDwMrVZyYhwIrXXoXVJ
	 wr1TIXffAyDPpAUVp7I693HcWiCHb2Fsf0HXTRuILotUCBRGyF/erKtzHEbFkvdhul
	 HJRgb6sP9pR8A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59FCC3808236;
	Fri, 11 Dec 2026 23:30:43 +0000 (UTC)
Subject: Re: [GIT PULL] lsm/lsm-pr-20261211
From: pr-tracker-bot@kernel.org
In-Reply-To: <cfd39d6fc7f9c03e7972a42af67256b4@paul-moore.com>
References: <cfd39d6fc7f9c03e7972a42af67256b4@paul-moore.com>
X-PR-Tracked-List-Id: <linux-security-module.vger.kernel.org>
X-PR-Tracked-Message-Id: <cfd39d6fc7f9c03e7972a42af67256b4@paul-moore.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git tags/lsm-pr-20261211
X-PR-Tracked-Commit-Id: 6fcbf4d870209160f85553f3c8dacef771cec0c0
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 69bfa591a65b318bab6efa81ddbe1551daa7c1e1
Message-Id: <179703184190.1012652.10761912519491913455.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 23:30:41 +0000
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

The pull request you sent on Fri, 11 Dec 2026 17:25:18 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git tags/lsm-pr-20261211

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/69bfa591a65b318bab6efa81ddbe1551daa7c1e1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
