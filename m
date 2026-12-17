Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535671;
	b=NROyKF6CiZKhAf6CmfSWQKt6Obn5u902Fv+uX0cc/XjalB7XyiLzqFZ/iqEsNLgCNL6I
	 4pSkLeHXOivdkn1pn3cgej8nn7MLN5tUK0R0wd/BsyCxtPEeLYg35/hiwDLMN7r4IC9Bw
	 ygTleXnuq54Ol8M8sCku1OwGJw7BqqaXBpljTBTPCbxH+YnsoyCjVu/QuE+Wdn+2ABUfi
	 6RNmO6GUZTtPyERRVZXp/6cuIaPBGe6I4fqZ6IjM2RznLx/elc3yngpJqrbgmGPj0GfVt
	 6K66SlPKV9bQN0T9hlrcZXKmVziIQa5MY+NA66q/e6asqfbWZ9V65hPRdUCsWKCBb5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535671;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:References:X-Mailer;
	bh=X0zF7h6YSgUO4wRuXClg01akZPfXSiu5uORJCWh9kjg=;
	b=aZjPWBvQqKzFRat7ZgCZ437yTlp4aQ+xegdH/Ts+yvQOopispgDNIweoFHBWEzD5SS9+
	 +1EU+GSaCMQz0rY4h73aWKJ2uF8+dyK0OP8igTFcmmn71TQDBw4SSICsWYRpoCt/qyGDQ
	 M6h0jbdNIB26aW80ImKK7BDKgYrfB8TwQX1PNWSrOO2mH6RmYx1E8LLoDkMfLDrKX+4K9
	 4iKKwexDsbsDn4I3ormQ3m8jUEMyMbLIb3xDkQOiywQn8drjhwGlJiCDHuDHyDdm+5wsa
	 umPu9J0EAJdrE0x3ZipuedVIWWfuQLCp/YqVE2ESCKJfIP2l9SFt+mU3qb63ttf8HoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=DxfBTm0j;
	arc=none smtp.remote-ip=66.163.191.211
Received: from sonic312-30.consmr.mail.ne1.yahoo.com (sonic312-30.consmr.mail.ne1.yahoo.com [66.163.191.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797AE606A32F
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=DxfBTm0j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797535667; bh=X0zF7h6YSgUO4wRuXClg01akZPfXSiu5uORJCWh9kjg=;
 h=Date:To:Cc:From:Subject:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=DxfBTm0jDRgSGeHJZdvEwqEa08x9g6SNjs+pi96AexkfPEwtO2AV+P9DL/M4AYLrVqH/oVXQdAT
 Jc9nZP1mTSsfRqdHB3hR0fgApXV6QL0OQpT2aCq53GQKACxbUcjN4+ARUHBUec7tieoK+3y1WvI5U
 trXdxwE5ZO6WAl70kKxJTKOCWIOupibHqwKh0qwQ9FcKzLrGFhNMQKLD8K93+Vb6nLACfit96pZ8p
 dv7ZOn4bG436JtBcCfy174Xt82B6x50TyiNpad0/mO9c9FBEQrG3zYrRxYS419q0ZlPoIJl++gnTW
 8vcRGnBhQxiVeHDhiG4OdNVF+pWM6xXcwb+Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797535667; bh=rlO1KxlKn0Mjo4U+t9er8/SVPP0ZkDTBug5thisxBik=;
 h=X-Sonic-MF:Date:To:From:Subject:From:Subject; b=GHkf7p4tCuD6KDOOXvzPOWkNeYs
 rfMBBHu1uzxbGcPlatQf/Qe80gdp2yhpPHfke1FBP1Rh/TK9aRlNtHjdZnWPMbngOSWmeo0oJLmCY
 w9cJyjZTiXZLIG5Y+ONJvlLsrCAmUiHgB/VHIeZAKp3b/PYDTXSMjMQgF3pCRhKcKBFl5147zi8tr
 H9Vp8Lhy6NsuZ/hchjIz8qORJc4BurrQYw/Owcw/1Lttl51tTj1HBGsOk0kwoq9X0iCnvGaSvVoy+
 gVqCIXs6AWGrGqD8n0M+6o5Gt5Juxc75DYvOKhzTT4NaR/u5wVcswGUx8QB7/eA4ke03LViyXMQaL
 4sYK0qg==
X-YMail-OSG: P_K.t_cVM1n8jo1JKv2PcHg9f6.26auK0In.tTgMqFlIgqbIjZ6MtyFmhdSCBP5
 zQiuX3IuHH3KP3_Pi0jBxddXZ0K3ioj9zqONAuLKuvSMpwvqVf0C4tSRLjC1sjv0TRen5W0Q5o0O
 U3djBogiIQPrSWCLyN9FFz0V7uLgNd8MGqtJ73ECTJvdMTqo0KabyNDMo9SVvA2sPBwV4hlzJgFa
 a0O3HpQ5zetJJywZgDeYlMgPNwoqmOtGF3ryYW4kJGYD155q6mU8ZgfzzUMu7gamErUBLszcD824
 PNJ3UM8HLhNYuxGSioxYsbeEviNitCgYwQNL1FrheNfMrYknuLq_yCtgC4glW1AL17FsKn1SYGau
 q_FCp2rIXPLWlPgZ1ihd3Pj1qGmidu98nYjhWISGscnUR_TllvFJXORZKks9ErYhzGEJSZtGvX.7
 rGLLGkzmbpskQlCQ5IJlfGExxt_0LJyMxvoX0YLinDepJGHaL_HGxHqhfbsLK0YOQWOwvKEhAim5
 guy6o57Da0gI5kqVXI2ak9N251WSqmoxl4WRPQDOADrjMVG9dbDs.VY4Ec4w3G5C2xi32HhmlhAi
 GAesI388o1M2SNaeKD671kI3OMtgBoOtYMCtqr8dmDPibl1HEvn5c1punUSKyX3fqG349_ohl69b
 SE5yornPaPkiHtfSlStjJBX62HYtAWkQIuBsew8RkdoSywRZkQalQ6uBf9reL6mOBLOUtH2gCaWE
 B3.uGlJGy6pAGBNq3BU4Wvk47aA8PHHTQF6TNDmS2nAdtTh9zo5.L1lmWy30F34HnBQCn.hN.HkF
 WJ0zdrdsU3Jm2Y7Es5I7IhpkVmMJbn5SF2wD130a8vOVZ3HjxTji5dsJTqO1tB0HLuVeQFpHUmDz
 03I1a1SBcdDzrsGK5HKjm1BHebgXFcxMjrXIfodrAxZNjOsPPWaYhtg2TQmShNXCo.QlkKxcixJN
 WdXgcLNbCtblJrugzQzV7toz4O0dERflYSZhQ6aXAEHuoxTwKYwdj152lo_.W5V3GxQMiF2ts.rn
 kR.NREX7fWZtLiPr0eHEnZhAYcpw9dieMtJZw3lHEnqeAsscVk1gDiuJcLlsK519ufSlDgrI.djH
 M29UdX_5pMf6u5.7xJEGPUZVaYHQK5WGmGtKnileobHGz2GkrH8kZWxTbMg1CR0BCdPJk8xZBP6H
 AEwPW7SFfvKmwb0dj8Q7BXdOESLW38no7a9WpAq7HrtR7JFI7L8XJHDJpbf7EsWG6jsTcwrO37bQ
 QiHpEgpP1YkumUTG3V0hq0sWn.e39HHIXp98gfo8xMOz_xbQBYZh5egxMzIlC2WpmUpMIwu9PB9G
 raVS8wi48h1v7CIqXAdB9taazDQVXpUOgnrmY146LHp970PdENPPG0j087ZkkhWVlTQKk7aFvFFq
 3yq7UyF1ToQMxztB5qLLVFatIYOsBQ7Xb7F3QJBfqCvz0fi1YoFvosZ3sj5JKxz_uJwhoNzHu5ah
 k5VviORHPBPgEpza.qFaNkK5mWEQFQPQRPO4FxQ3XX_3RxD8aJZ1milBfwC3efH3Ui2boYThflse
 FDAw3Qj30s9GxYFeSgDaAxtJz7F_i3_vn53.1zcalKPVpQmjrMOG5JFW6O7gsD8m0h5EkR.sDqNB
 NYSfYa3gWXkgdt3FY4FcmFt05tiap68G63..aL4lv71YstqZczyIm9FCWm2vxyyZ7pJonb8omYI6
 raLmnqbsff3Hjg4GJl9h1ENQttG6Aj80cEaFhPU6ku4xZPm9ofa78e5yG75PH5Kv.yon4wVAym1W
 Fa9SfksipESIWb9nkCDlt7hWIS8HrrR9w6Oec_9EJPaQF7fv6M7Dl.f8bbWKDKo0KCiCrOAFpvzZ
 zbsJc2jhhrpzuJ27XQhRwprOIECq0YeTAXgbde5iehKVjyzysxXWcrP1NBu58ZP4GLNEZNhtuVl7
 fTxipsbqi3zw.DUqjkcR25SGNH1w3hUBYoqJxFNKMN9_mDq7gXc_PZwox8TljMYpSFvKOYDZH9DJ
 Wm2j7syZPUleCyHeq7lfvb6_kNecZj8nEUpnx0WQ9zSvJ9kKoo7ACmuatDvo2H896i3aLozKJR88
 0eKVH2rqyBQtZaMjyNgNXZriltYdNofI43Bncho4Wo2PnqyoDSNlaNeJsJ4w7bVKmhPWCeBIejVM
 lBD5jIhgoCmlkt5VDnPnTtPBWuhei6wCI2VQCYGxWLAEwvYpw_FwoteVE.BR76DUzycOqyRwSXv6
 zazzpqdz0o928jti5eHI0xby2YBRLekstDvNGLNFHfJYeSk7seeFx_XI77hdMNmBy0eXK8y71Gfe
 kZap2uL7Eca0v10Jv7BJsKeyV5Lj62vk-
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: 3836ad38-ed92-4ee2-8cd0-2ac4bdfc81d5
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Thu, 17 Dec 2026 19:27:47 +0000
Received: by hermes--production-gq1-7c58b65db6-8mw5p (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8b2cad7a94148f8fd07e9b3e00c92a18;
          Thu, 17 Dec 2026 19:27:41 +0000 (UTC)
Message-ID: <8f53ecb1-c41c-4457-9637-ec748e665267@schaufler-ca.com>
Date: Thu, 17 Dec 2026 11:27:39 -0800
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LSM List <linux-security-module@vger.kernel.org>,
 Linux kernel mailing list <linux-kernel@vger.kernel.org>,
 Paul Moore <paul@paul-moore.com>, Casey Schaufler <casey@schaufler-ca.com>,
 Hongjian Dai <daihongjian@kylinsec.com.cn>,
 Manuel Ebner <manuelebnerli@mailbox.org>,
 Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>, shaos <shawnq1@163.com>
From: Casey Schaufler <casey@schaufler-ca.com>
Subject: [GIT PULL] Smack patches for 7.5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
References: <8f53ecb1-c41c-4457-9637-ec748e665267.ref@schaufler-ca.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Hello Linus,

Here is the Smack pull request for v7.5.

Everything has been in next. There are a pair of range check fixes in
smackfs. There is a typo fix in a kernel doc. These are all minor.

There are two significant changes. The first fixes a flaw in process
labeling in the face of io_uring. The second adds smack hooks for the
file xattr system calls, which should have been done when those calls
were added. 

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/cschaufler/smack-next tags/Smack-for-7.5

for you to fetch changes up to e99d9a18bade7b49e2aa94ad8f4688398edbab74:

  smack: mediate file attribute syscalls (2026-12-01 12:57:53 -0800)

----------------------------------------------------------------
Smack updates for v7.5

----------------------------------------------------------------
Hongjian Dai (2):
      smackfs: reject out-of-range IPv4 octets in netlabel writes
      smackfs: fix IPv6 netlabel prefix mask for non-16-aligned lengths

Manuel Ebner (1):
      security: smack: fix typo in kernel-doc

Nguyen Ngoc Thang (1):
      smack: reject relabel-self writes from io_uring workers

Shawn Shao (1):
      smack: mediate file attribute syscalls

 security/smack/smack_access.c |  2 +-
 security/smack/smack_lsm.c    | 44 +++++++++++++++++++++++++++++++++++++++++++
 security/smack/smackfs.c      | 24 ++++++++++++++++++-----
 3 files changed, 64 insertions(+), 6 deletions(-)

