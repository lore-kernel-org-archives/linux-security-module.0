Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027923;
	b=BZoaxmmGNDeCUGnD0YZGX+xNqYDhWSPdxihjl90BjzkZ6AVmEipjaLAY+6L4/7UgOD41
	 Gf+7ZfeI46EVWhMy8SYPjGL4SgN6YH8h673HgS8VtopoVSvCxGFwM+lUYIWMqI7nepgTS
	 I38WkycOtTcrSR50AvTtVjjJrov5+IUyZWEpqeoNAHQ1/yaMZxc3bSQDaQ95yoNtWozJN
	 xpfFSoYrrBdqThMVhUKMCyWquQgxDnBlTNmB/qzLIxBxxdCD+d4L4QM9SvunlXjlIF7E5
	 y0dVN8sqzXmwmg+dkXEioiSJTeL+9dnwCwXqvtDTJquEHVwsdA3rk75Mu8UEPjZ0k+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject;
	bh=WMQUEAccLVRcy90qG4IZOl+qxFWq/n4bjNEWWNAW08s=;
	b=XKNW+0dqYf1s+ysJE+aBQSF5nAsNNRtFSlZHiG6+R4ziANW1PAhQmOK/1OmXfEhEO3B+
	 f6TaHi89Yapyvtwa5kMLoU+3DHIWdzAgDPjML/hjA5Wo52Ugij8IJb69qYmYbHlBEMP4x
	 6PS7vJhp/JHNdBzf2I8debtblfQm/Cyah7WSUggbQbc7JmOYLNcesaHuf0IlWVk91S/EE
	 D6w7Si2IhYcgroK3VeVfev5lZvcHA7/cBWbIEy7+R56ZnUwL6AAP9P/wzn2HoDFUEsBjE
	 qvfmJtogwKp+vAI0zxrxTU3XXXDRyQJGtBz3gfMVDa6ptrMDPCQcj4ZGUNxaUaKGBgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=O+PdvdFm;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E420C606A31D
	for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 22:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E420C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=O+PdvdFm
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-91f0274f88cso17179496d6.0
        for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 14:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797027921; x=1797632721; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMQUEAccLVRcy90qG4IZOl+qxFWq/n4bjNEWWNAW08s=;
        b=O+PdvdFmCZ5kBqSXgvCzXJ05gcZmaBVhJuhnhBKWcPPH2PC5SDy5OeRVfSu5wCwyKU
         UeQyyiyY9BkywYSoy5M1LMyqv7yrTo/eL4Ob4ZfuPIZVT1GVNNlvc1FF+vuzC5LSrNpZ
         wFyxYU7YE3a04lImMD/O7AjHQ53zidayqYG6+n2onM2qi630P3g5hhrqTM4MSqFa8ozx
         XH2JQOVbszbkZmdBtHDnWWRkfQUdFm3E9/NcLwMwvSTx7Y32G7bR7oAWvIkRU/q2ojr3
         PRhbGUA8duGPocU3ERPCH5kn84R7PxvDxLcH2dFmFC+xFmkSfe8oienM0Br/dwvDCnXo
         iTqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027921; x=1797632721;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WMQUEAccLVRcy90qG4IZOl+qxFWq/n4bjNEWWNAW08s=;
        b=2b6hYLg03JWgjRAUJNVUluHB+y162t0tAVyCCTHIE1s1YezsqOw5cRg2gs6cqNM2Rc
         hm+OtTYdO/pAzZD7A+58FDAY440WKES9ixCuwQrh0Zp/rKnH32CFzlsrEZlJ0ZDRL97M
         jCAthnmJygWMYDbjV+/AOcD6zRkdFnyhrt/H8mLMEZIZAlbhFh1r7HOceehANnzXw3GC
         u2fpDEURRCzsgc2Ng2EhjtJCHwHb/t1nAe0U86+xDVr69sNuSAW7v7pkDWXa+fPj1kYG
         LqcEF6vWugZkHh2d6gnR9jIdcS6VGxhbVLwAwUptdVYlo9TQTDJu5zyz4YqMRRSaLC9d
         3R3g==
X-Gm-Message-State: APuU4Z+byYzO5pMs+YwnNfc5au4cgJ5csl8K1vIguoHKCnouTDI1pwwE
	4Q65bjWycyPtuX67AN3mLH9wYZ5MErPcvOxbY60gdUkUQ13gIdD7bwj2XnQxY2o9vQ==
X-Gm-Gg: AZFdTZeqaCHYTVZ+Uh5k0TiMSnhLVtdUnNRJDtyDt1hXpP9WZuwomZ+jfwd0eDKgG3l
	GV1ae2P9ziSvKdgK2oJnmQpcnsVzNXwU9aaoEK4wDSDFOFfVKzGeMzU1Gccw9bbsswkwVcdWJZx
	JCXKHvZy2FRQm6VAsd3aaeJ+bEOzZbPnxHII8gD9YOkOuQgUgN26bJnumEr8UZbAFwvPgE4T01c
	R3HPlhirfHWW8VMATWm7uDfdJxuYx0YMoAgnu6uEcbAOrD8+KtGiO032+Z0vxpR6BgQI8RZBQEe
	zunTRWOxHAOT39RbuA0beTEOaZWUjTPqnqn5gPAw2EEQXVrBwUUZCPdOrypSIJrEEKxS+boq2vp
	f2nfusH71coIIXpp21cFPzFrKn+V1sfTN6Mqi1CLCdt9IBd+LBkbjrYCswQBDIxVR4E/HETpWbc
	9TYxmD3nJbR8E3KSyfxnM/ulsJCxOP1xlbvgfsSXb74rXBi27UDcKnPZeZjErNAp97mHHtVcd1v
	XAIVZ+r46kvbyFk/lGl35qqLl2zt9hlUsaDPE2cMwfyM44632quMtplJ+2msYO0r64INW+MtM6W
	YvV/dePucfHMNJwiNOKIR8rinzI3URGNMGHe+rUNs0q2IemftlDMCr60Ftd1TZaRE4GjxCsdsIU
	4HsJtzNis7f8gZbskqOscHmz00TV8BHiGB0kdC4a5a4thtqJkaJw=
X-Received: by 2002:a05:620a:29cf:b0:93f:3bb5:5452 with SMTP id af79cd13be357-94ae6df5df0mr667151885a.15.1797027920852;
        Fri, 11 Dec 2026 14:25:20 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4a4b293sm328866185a.4.2026.12.11.14.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:25:19 -0800 (PST)
Date: Fri, 11 Dec 2026 17:25:18 -0500
Message-ID: <cfd39d6fc7f9c03e7972a42af67256b4@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] lsm/lsm-pr-20261211
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Linus,

Two LSM related patches for Linux v7.4-rcX:

- Fix SafeSetID to check the GID when requested

Unfortunately, when a GID check was requested in SafeSetID it would
mistakenly perform a UID check and not the requested GID check.

I'm carrying this patch in the LSM tree as Micah, the SafeSetID
maintainer, hasn't had to send a pull request in some time and felt this
was the better/quicker option.

- Avoid a potental problem when auditing paths after task exit

The common LSM audit code potentially has problems when logging
pathnames after the task has run exit_fs() and current->fs is NULL.
This patch avoids printing the pathname in this case, instead opting
for inode/dev information when the inode is available.  As a side effect,
the fix also consolidates the inode/dev logging pattern into a helper
function which cleans up the code nicely.

Paul

--
The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git
    tags/lsm-pr-20261211

for you to fetch changes up to 6fcbf4d870209160f85553f3c8dacef771cec0c0:

  safesetid: use real GID for GID policy lookup
    (2026-12-09 20:38:22 -0500)

----------------------------------------------------------------
lsm/stable-7.4 PR 20261211
----------------------------------------------------------------

Drif Abdelmalek Mohamed Said (1):
      lsm: don't call d_path() when current->fs is NULL

Sung Byeongchan (1):
      safesetid: use real GID for GID policy lookup

 security/lsm_audit.c     |   70 +++++++++++++++++----------------------
 security/safesetid/lsm.c |    8 ++--
 2 files changed, 36 insertions(+), 42 deletions(-)

--
paul-moore.com
