Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077784;
	b=0HoaNuuELi4cungZeUvNByCAZj0WjIzC+IgVzEMesDb3asxRqhSwrL5+8WEoCPld3i1O
	 6iCUxVge4srCPdUr/1wmQfzDaT/pyMHwiBoQjLs2wRkqzm6xoFIWOqWmdbmFwPC9YKgtl
	 0WB8/OR8ANTFTjIpxRntSmV1FSCA++JGFyLMULRRy3QKtcW82DGIR++91KG2YK9t+mXOT
	 QqZgPKvEmgG16CDkTSF1JnuJpoM6p10TTM24zKfRyGZSVMugtDo2y8uEqXxCAguuo42mm
	 8I4uxKbNaxJjbbsiig4OXXm8OK+x7/Pil60r7SuhbG6ATQ/Y0iyt/S7aWJ5swOtttAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject;
	bh=dQBTX0jrhrFXtlUFUB8uYasV9NXQ77RXzTWyQVxB9L4=;
	b=MvRVpsRnmc44fzMvM3UF3koEq494qTgyXs8dsfpST1cr6HquC6ve/pjPk+KSQznstdyd
	 aMHDOb6xAuxOOYYxAwL+LPBsNamiehD6IpKx7IKFOXzEKsJQ6do6VS/djmOR8F0EU/PTt
	 nvIbpaLcQlf4acymDleFGO0PltVpDMNa3I+nT3Qw3K0uzOC/B5tlMUOFsZ/+Nw3fQK34/
	 l/fhqanlhhbPgGzCNKTwMo8W2FLhsPz8DWzZFkacalsnyajLU8bcEk2t/TIw5CTsHhFxN
	 Xp6WBI4BNOZGvB3PTxRQBpuKTYxlj0EpiTQDLLekd43pvuRi4JV4HeqixdWSwxEoJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=fGyfnjyf;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C07606A325
	for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 22:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C07606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=fGyfnjyf
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9214b9e4d74so60617256d6.1
        for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 14:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796077782; x=1796682582; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQBTX0jrhrFXtlUFUB8uYasV9NXQ77RXzTWyQVxB9L4=;
        b=fGyfnjyf568gNVYEOGsIE3pWgR66bFjPS28JCFo35Rp4YEQ57NFHfHIKUY7UCu2vOd
         r3ItPmsAx4cg7qkS/Prh9yhFjuFWKEfyooWGkY+uVYhL70ZtZZBCuNFU9LACqsDlajMl
         JpSbNBpid1Qn8+iPKc5n2DgOmyDFFOTezYOmWqaRYalqK8qvE2/n9T53WumfpwabXq65
         DWjY3OJkJDyHsp698UTNleEc3xiegE/pecZ+cyTwvFY1dGs+ZdQ04jAM+IEfT69544Ez
         JaoJH2mU2Xc+kZUjyG1iffHFV/u+NusGfCvEZ5W8QQ9tK4rguHRy9aBzx95hF+cSHt26
         Ke9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077782; x=1796682582;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQBTX0jrhrFXtlUFUB8uYasV9NXQ77RXzTWyQVxB9L4=;
        b=Icu4/dt5cVLFu4ObideSiykCMwihZakis+CG2qnvdMGFkn247tXejK7sbk9ceV9E1l
         a8wiWsrMm7l4gnU0XglvbH4ZAmXAapmiLDuEyLFE3tk6FQx7GKcz3AlcIJHPg7obIQA3
         TO6PRJ5wIOZT2K2BnyI+Nnd0ww0Lt4to/rgfPdhA1kiXaba8xy/IlkM0DpZD8I6AZQRK
         wk4DooamaAPGAz2wEX10rf3V9dPenw7U4rkdNuJ/N7UNui7V6ekkuM885h4fXid0DpAA
         a//wtawqbP3FUw9Ecn8Z89AtFlOLl64vfqKg9t8lvRasaK0Rp6AaLX/CkZit9dAf70gX
         bLuQ==
X-Gm-Message-State: APuU4Z9lWn3wgWnRzq69kyWeuOCPK8S7hoMzdCuP97HsjyFIXcmrTGh0
	3vPrzoBpCRj8Y5xnyGWnUU+esy8QM+DdKYRbm9K0UwglazuLJKyIIjcujiJr82bAfA==
X-Gm-Gg: AZFdTZdBHlhI763y9rB0HI2C1kwXrUuTwU5TTMIZeKpP0Q/t1z4uMp68XHo/luwurVB
	rsyrVkZ3WDHAFiLMzu6NS4Ls1GQihbG4j4AXSukp72pgGf+IpPcGh57XanE5MbeIgdAK/C8lyqu
	M4ch6eGXx6vJRIbt89suROg9YOdmOjVgj6S6NReiCJC3gG92uoZ73bHeb4UB3NM0/lgGqn3/Eb5
	wVv94Pe1JxkkDlJWamiCX/Cj1rA4pQg/G+Vsv1+ELU726I2EjWeG870HBfglMDNhWWknJiCbcdb
	seaCw2OHeggxtfOmLgtUUt5SukDBJtG6tWo1Gf0VSpcb8xi283ewzCFI6mc6XRVuGlGs+svZvMz
	bPN/tsduCUIbmy/fx/BYo+7ETer0sQgzoOfnap5V8d4SDt2JhJ9cSkS4JEdTbjIbv33V5uePcgc
	1++7aNj2uUAEC80hTE5zYrhs0YwB+46sY0YYD7pbbVO+J+d2WUNMVjDSKQlZHJ31kPPpYzKGTOB
	iAsI4MKZ2IzYdM2VnORzBJDmdm8Lf8KrbtmWgYpxwGlrXxkZZEo6R1Tr8Waj6goXX+O9YJWqZeq
	K/oV8ofIY2YjJyNf3NDYjGSePzVmcHKOrAnHmO5qnFpG3IYTpwvyHQZCXRDeeDQ8rVpHcXP2eQ3
	jg+pX/87SQBSTYxg3HF2mJvLZeIaa+Q==
X-Received: by 2002:a05:6214:2dca:b0:921:1255:4be8 with SMTP id 6a1803df08f44-9212e07819bmr697289216d6.6.1796077782529;
        Mon, 30 Nov 2026 14:29:42 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92181384803sm150069796d6.43.2026.11.30.14.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:29:41 -0800 (PST)
Date: Mon, 30 Nov 2026 17:29:41 -0500
Message-ID: <2ba6d95e9b717b3fbf37c03009a1edcd@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] lsm/lsm-pr-20261130
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Linus,

A single fix for the LSM framework to ensure that the
security_inode_copy_up() error handling code properly cleans up after
itself.  Please merge for the next v7.4-rc release.

Paul

--
The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git
    tags/lsm-pr-20261130

for you to fetch changes up to 1868b4bac64325bf0059bd141d0185c0de5469c7:

  lsm: put the copy up creds when an LSM hook fails
    (2026-11-20 20:23:29 -0500)

----------------------------------------------------------------
lsm/stable-7.4 PR 20261130
----------------------------------------------------------------

Chris Mason (1):
      lsm: put the copy up creds when an LSM hook fails

 security/security.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

--
paul-moore.com
