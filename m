Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962435;
	b=OxMNs11S9f3xa+1mG8nHCHDUMjDC8684l0iNCYXvs21Ouj0M07CRbmAZiVZe7nPXYyXT
	 KSB8/vtJtv/kar/cuhDX685HV6wF/wQsqUQ7iQwhZQq2ZqpAqOLLlo7Rp2xtPR3TWSZvM
	 nPhAIfK3RHnS0vBeBb8U4lzRnHhz/5dHqpl40db2+rNKWXBb7V6DMTAlVShG+DNA1V5D+
	 m2LiE17iJ1yiSWgxNlMFfQWPI09rhRCQ7JapUyYqa/zHs8caxm0iedunylpf37PBEUQam
	 FpqKcIUSlgoE/hl1dt/IT+vBP5DgbUvPTS5w5gKvLHzQryccLbs49b5SvrnL2PHe1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962435;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=m+5D9JCerBqWUn+EcPNYUw/0iGGDgTy5ozSSUg1uZCo=;
	b=bTliw7s2E6g1r2AQegr61lTcZ51JYzl/oYVxoQs0QlobmaW4H04R5auSIJEqbLACQrAt
	 /PrxcbqeOW+t5tryL4x8RBS99cEucKe8I197get2a4y/neCRRuCN1t4OAdywahDAf6Fvk
	 OHPrmkwvjxakJMIEW3EuoNWkLsYUKryGQkc3ma+jMHpXOvsXVyY9+RHEOYvO0tCe/Oclg
	 vz92zaH3OO3C0iqvSuXtT0ubKdFRimkATdZBbAAn7vMlif7bpXheO82SfNYi+YN+LqtSu
	 O4YjgjgIskYIMq4ZSPQHakWzUhvLoCfnz5STpg0zTj8UMHH+WPUmb1GXobExdl1qpjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOGUi4Tr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB308606A68B;
	Tue, 22 Dec 2026 18:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOGUi4Tr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C131F000DB;
	Tue, 22 Dec 2026 18:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962435;
	bh=m+5D9JCerBqWUn+EcPNYUw/0iGGDgTy5ozSSUg1uZCo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fOGUi4TrLBHjkh/Yag3+Y/y+I7SNAxKPySmNExNdzPqMDXrKiHiU6aDrn34ggTGXE
	 L7ykmlaLvabqpuLUj9IHKY5ZDGC/7O69EMJrS2tpaU0exL1UaQZBdnc5ZE5WDxjg6h
	 4animsyjdjLyrW9/G2HcDkmwB9oqu9/d/NruaJGSp99HI0Zuky+gzog6k6gMau8neJ
	 rB1GCZaHXGKJkBTXRmODeN+z41Qz32x+U2MJScZwxg0hZdvrwZRiLPDkqq6ZHwkhZl
	 JvF4QHxFDgVmtHzuxCMowcZufYjpRvq9Ql9d3JcPbNmhT6fTIPSiK+Dr1ob5YBZHQs
	 TZuCeXhKCnxzw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB7D3808236;
	Tue, 22 Dec 2026 18:00:35 +0000 (UTC)
Subject: Re: [GIT PULL] capabilities update for 7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayk21LZ2Lenq8no8@shallyn-amd>
References: <ayk21LZ2Lenq8no8@shallyn-amd>
X-PR-Tracked-List-Id: <linux-security-module.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayk21LZ2Lenq8no8@shallyn-amd>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/sergeh/linux.git tags/caps-pr-2026-12-18
X-PR-Tracked-Commit-Id: df025989bfdeca11c2e3368795bf0b3b6d6126ff
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ba9d83c4d88ca0554cdaadc6be9af6940764fcb0
Message-Id: <179796243438.1050280.10560218418118797324.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:00:34 +0000
To: "Serge Hallyn (AMD)" <sergeh@kernel.org>
Cc: torvalds@linux-foundation.org, linux-security-module@vger.kernel.org, Adriano Cordova <adrianox@gmail.com>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 08:25:24 -0600:

> https://git.kernel.org/pub/scm/linux/kernel/git/sergeh/linux.git tags/caps-pr-2026-12-18

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ba9d83c4d88ca0554cdaadc6be9af6940764fcb0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
