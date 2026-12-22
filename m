Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962425;
	b=KQ3LMnsvrte3vMgMIrecX1P92CmR+Gag5xpfF5EWKSWs+3hWj3bmqFIV/y4zgcUvEpiR
	 cUk0HjYX+PJt1mRMow/ctXH6gFrhNeFcIlPXKuOZNwxDg30FYM6puOnrk8ffPMxAs5CPl
	 u6Gymws57jybAqBJ3sGcPM9TxssNp15pipJ2pP2sc9nrQpCUSKjpNn8zrzk2LYiz42WJk
	 fe1ZLqbATEb5FmRhowPWDqujlpJ6uyDy9iC5fOdxRFx2yKnFJxMoVUW4cYJP8+Jithgaj
	 Tqg5nurAsIks/6qiPLyr+5gBHtOvRkRvKobbrRHTifAmH9M4aRnJc7jDk2cMiIaCh4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962425;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=499OB7A8KCI+njMDwDvb8ho1Vci9Ya5SdesesqEax1I=;
	b=AgUvnEY89Aaq0Mw/0vez/xSgD6bxjzNyZSVrAd05dlMoz/AuvqgBFlC/f7KAg2rqFkGJ
	 n3J1uRVrsb6m3nBs0apub3F+GY41PgeclbAf3WPx1OZxIOI1J53TqHm60NCyPWwXPFg3U
	 cKEojFyJyT72pWVzluYXs8T/Ls0ULoccTBjIWc5+yYaVTTjL4RvC0c8FYpWg8plgrsY/m
	 d608l/tLgqt10BqA1tmp0C/+YTehwCiLmypcsmMopSobsDgLrMGqvpmOFz66XUGoJ0I93
	 5i1oaf5z+Zz/KZ5qCfkPn3aCRhwz2aFTwUsuRAa7bA/Lju1Y1ruouWjX6N8X9D0iZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3S7qIoG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE55606A68B;
	Tue, 22 Dec 2026 18:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3S7qIoG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B301F000DC;
	Tue, 22 Dec 2026 18:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962425;
	bh=499OB7A8KCI+njMDwDvb8ho1Vci9Ya5SdesesqEax1I=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=k3S7qIoGImPMp+3s6JawW/ZsCnVhBQa6+pN/W4IXSyGFaUtfZ49j1m7dNCFAMD+2v
	 +h6nCTyXWplkUSrrG3Mihx5KKZgWW5+lRYsl6tTHDgSSlH9T9YsLmTAPBTL3JQfREM
	 W20x717nP1tkfskO22XEjiPkJw/pNpoEgOW69evd+w+NoXSB2nn327LIUCGUTpfQyW
	 KZKVR9576tgd6IagfGm5oHYEpHzkdyOR2HuCauvsPkh/htWyp+4+bG8YrMSlcQ6t9M
	 kVTxMRRdbXCJZiWmS0dI0N/BxkgTZ0cB0Qpuw8TDLu9bk5r0eWVSImGHTa4yWx4Ss9
	 vlathTtYirPmQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBD13808236;
	Tue, 22 Dec 2026 18:00:25 +0000 (UTC)
Subject: Re: [GIT PULL] Smack patches for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <8f53ecb1-c41c-4457-9637-ec748e665267@schaufler-ca.com>
References: <8f53ecb1-c41c-4457-9637-ec748e665267.ref@schaufler-ca.com> <8f53ecb1-c41c-4457-9637-ec748e665267@schaufler-ca.com>
X-PR-Tracked-List-Id: <linux-security-module.vger.kernel.org>
X-PR-Tracked-Message-Id: <8f53ecb1-c41c-4457-9637-ec748e665267@schaufler-ca.com>
X-PR-Tracked-Remote: https://github.com/cschaufler/smack-next tags/Smack-for-7.5
X-PR-Tracked-Commit-Id: e99d9a18bade7b49e2aa94ad8f4688398edbab74
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: edc6b0a920ac2c3812e166e87ac0cc287f2e515b
Message-Id: <179796242441.1050280.10945180730328382993.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:00:24 +0000
To: Casey Schaufler <casey@schaufler-ca.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LSM List <linux-security-module@vger.kernel.org>, Linux kernel mailing list <linux-kernel@vger.kernel.org>, Paul Moore <paul@paul-moore.com>, Casey Schaufler <casey@schaufler-ca.com>, Hongjian Dai <daihongjian@kylinsec.com.cn>, Manuel Ebner <manuelebnerli@mailbox.org>, Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>, shaos <shawnq1@163.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 17 Dec 2026 11:27:39 -0800:

> https://github.com/cschaufler/smack-next tags/Smack-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/edc6b0a920ac2c3812e166e87ac0cc287f2e515b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
