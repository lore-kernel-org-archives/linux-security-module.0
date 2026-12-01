Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164648;
	b=j4bshCsZqMwMOXdS+L655Q2inqFAJGS7NhFneYGxCo5YHSL8IwjpSvqi1zuVBVOJPPHl
	 w2UQmNeCvEefQbKPd4yZOK+EW5WDu0fGA8N2uZlpzaE0l6ema1op6tAlnOviEgv07oJyz
	 cGNpdoA8hOSXZHadFux6ZJhfPlP1pfp1glS9PygCEOX5NGzuwXpo+duks6GxI87goSgCc
	 yVW6s1ZS9S2y6zbxcXULV7lZywzgpdP38ZlTV7OsUqJvmQVmSZP7FHiyvKuBw3hjTSoi+
	 O6UeYmwPQiTVnu+imfVRWbTOUl8+TO8zIKC8X++1PWuRI4uhL/M3m4HwQ9Y3IDdDxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164648;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=4eI2IPIEcCbgADluyGp0LqWaQvEN6K3PBQrXWXVP6Eg=;
	b=y4fe6I+dUuA8UQi9LOqtfEUyzs74U2IQYhHIQ5lLI8om2JvKY5q5Ky/1LT5ovFD1/03E
	 lnYZgLXbld5S6/je0/YO3UDTO37ysBTeDRTbq1sFvtOb6eWjstAmEpF1QfbqyyJgLZo0s
	 Pyn9coqAU76nwT1ZlsTHYsPdG6lLqDlgjTYmtVfmKK2KpmBLYrpknvLxfwRXR+IKZulno
	 OHwnAp0AIVsNnhhoE+Ea+jC21f6PVNXi0wn7ATEP0yu9sm7ehlVw5x1lMOkRsJQgiEwah
	 vVOwsjrECbSPt4gWGwD5sf1DP9v5MaFxaEYVczg0bsgVlJ+PYuJp2voxjzKX1w50bXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KEHmM5K4;
	arc=none smtp.remote-ip=66.163.188.154
Received: from sonic303-28.consmr.mail.ne1.yahoo.com (sonic303-28.consmr.mail.ne1.yahoo.com [66.163.188.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C247A606A31A
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 22:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C247A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KEHmM5K4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796164647; bh=4eI2IPIEcCbgADluyGp0LqWaQvEN6K3PBQrXWXVP6Eg=; h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=KEHmM5K4qznl/HbfuXTNXrj8tsIeV7ZWP+rMLPuAa3x/kAq8uaQNp7LYfLog9lCdVmhGgoM8Pho3Tg4ikjL2+MSZ/LaulsnsN3pgG7ZN3ZrCbHGaUMldUVscNi+HgpKuWmDTILhrdKPGSYgJYlpoJtQZM/Pc+HwE9LGSu7+ZYfaAxPFf6z96qG0zG+VAEzgOND6t6bL2kYfKkxrRyZzQkk1TlH4l+gZz0S2b6nXdZkirCD10tMQxJE0sPiZPVRW4F3P4ZENO1JaDWEUZiq/uZqy46f9LGNRd66d7jWQc3BtrR5PgqtShCheJ3aQNI8fU5a6hR+Pers4R98sIYGX7bQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796164647; bh=u59gDMvm04ZAvPafprGwbaYhUMDrqfFcMZQlTF1lf52=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=dHIsgOFwgTpeP9bh9DMcqT+o63II66zc3NaYR6erhE/s/5J5Sq5ccM+DO0V5Bfy1KMiXpVd0qwx6yK27FHNpWSFV4LEaxBocru82TGB4zaXw5aZSzkUS2VPtApfc3LC0Ivkx5Je4dvQdPq8ghwFNgEoCL0UHBY4ZRnkxVMAmvSK9WN+yOn3I0zmjqYc38/v/XR6ZD/S9+qu/NksdJn+7VgCEdTuAKVS5IN7imI2jOt+bGbRz127j4ZNJNINcMNwK5XtCjrIBvPgVvg6tzWi+ZuGiFtVLVNvkHkmYbmJv5gUebVnPSsoZfBN33Kv5GnVSA7mHFKQ/XUuvLeHyz6bsLg==
X-YMail-OSG: oOeOW54VM1mvJJ41knBJY2CqKgTPfDcG80luHfBfx7GO6bh4EiuVQhiGtgkT550
 sa9rdLxAAOCWR_fVbcRzf7Qx7ebMjdqNzK.qdQNplW43At.Icv9sypIY41AAzpUQDUuepQhInrLx
 f9xEoiVCz2n9EPvfLf7rCvlF4PzMm6r2APvLuV1VnZh3drh237tvYUaOMwJNVAJj5az3PYVknnNx
 Mxmj_UykP3u5.BbnM.pagL7hIDCYb9Hz51lVDVBqXuHaliNwMIuBIFyNAD_5oNwjHwXTjrQ_GmYn
 AJiWYoF8_zookSKpjdKGCVJuDFgoDlzJ.N0M.hJJD4kpSMLt9PvKpALiAcDOGBvd37G8gV7Aq2pu
 7ifCCZ1.8A9qqXcXT2MJb3z52B7nhlrPLg788zXCa.0K1LeFQo_Gci_jpA1QXU4AD_2qt_DrUTKh
 TKoMIzta3D9_CpWflWQXqGJTQpPIQOUG4WPKWvs9fANWYvvG6TTYT96TNjKSbevohSzgnHf_b.l2
 MTRhkrXibiTZvuNfb1Mhm3ikc_B4lVj0XOthk9kcFRk26QuOjrh2cEoXKZcQyvg_vpvEbNwJrut6
 7ex6JEEzFJvFWol_X7c5dUMq12Aw4XBLTDk07H5ApsalhAVw7JAUqKYsVmK37i4G3otYmqPuysCH
 h9vHSreHznX4IefEpWF7r37km_GEZyZowP5U7eBuux6WsY1LUqy9f9jk4WdObi60caGTTrv4Rapr
 mouY6kDbm3Gxmh2NphkiVkni74VA1w2KfEOgmV7.3K1EJ4.MDVxPkIZ.ThVT7piDpswJo7dvLQ0H
 nJ.eUqVcEVmJlB1n.ff083jJBmy2Xv2KxUjtNB04K_oIarQVhp3OxcR8e0yvHrkb85NnfthiSj4y
 .VeS7BAHabXZfbTKn3mylCubmIeJEECJCiL.9U2bUrUHC5tPVwyVHl26dGH816ZPH5yJiG_ygSUk
 uRD25Qe_M7MpdnJzP07YSgX9ME0PGWbck0bGkpXo3CPO8.3eSaucfl50YvTe8HlXF27AQN6XC4Li
 eNwB83UWdFg_bSGGnCLlbBKN7wYdTLAyBk_MSa2s_ExGrfkSZLn9hOFZDDJoWOue7oDXKTTmOYSR
 oonL_oa78un3foY4nMyX_GWNWs0Yrjn2_gCEm1IxngKh3azlODk1p7S8lSNf3cGM1DFm4ZIW6cem
 Np3ShYywzH4yHv.wPNsMJHgi9e1OgE72K4UrSyUi0gJvI5nyHY52j6mxZVDA4fjZv9cD7D15XqMW
 DsOzsr1uYegAcuOw6KC3RJCOVTuuGoQbjwhIdp4Bf0tWjF_jBCizvuT5IqHvWQb6vzLn2MbT1NB6
 ItGBFtDsuuobBONi9pjwzgojkSqLXO1oNOfsC.sNKV.ckj1ykhPtb5thR9lum1xoOD4tOaxY90cJ
 anxny_GpC7Ba74dcRzJuhsgUvqPc4vhfaigSiAivdZagVG.uqQ76W0Zj4tFAHxaCKrpj06WdfBSR
 CJkzUtvfAnovB4Dfjh5WzjjxY5vBWiVahuriQHOygY6kJ9js1kreFDQVJhcEsvmtI8dFQKSSmyKG
 QCb.4tWx_4KJlS3bZH8HXvwg5_HMROY0KVL.SOLaWhpIOscpD22gffHmGRu23C0oGTlk3C.hoCv6
 YJ1Kb0DOvxxnZ59Rl3wii3QNpbUHnK_Rr1LjfWq79.K05m69edzts0OybbFjA2z8mLyu4aZL1crv
 .Trhm_gP04O7XkOTvXWbpA_b_K73naYb1_DGJ3mTPNZjUGgKUgHLT_DOw1weSX99OLzBj8nBOMCx
 JiWLl0isaiQJpT.CJTo3Irb5sU2wDCJQFTiVeyPiF43khjU87IrsR6Nq2VFIgBVXmaelcaStoAUv
 C5PL9.Y5dSZAn6oqE6bUYMlvgJ7izgUfgLb6XQSsDKUk8qgdQ1u8k8y1N2rt6554xN1MpcE7RX5V
 CungDR1CionRKAWpbq2fejRl3ix0YRyKv5c7wXMiCMaj5d3hEwnavvU3ytsLsnxjdnykDJBVS1ST
 Hjt1Qtz8mFGgM6_UEWwAdO4znBu8QOVkvAwjspb17pExzUMeKAQZgbiHoj1K7lmwkL0K9a9..3cL
 1oNGQgKcUHCPNXKwc34dB_xXaQhtAF68cNl8mJE6_4H2vAZ2OdnJ.vSiMXY273ugxspX79NTDElU
 VyjGrIKBgEetpG_MgDLPB0_hZLkmn84d1qRiBuFEjpCew6z0kdZWEl0.JfonTSGQDJmMiCAdrBKK
 mnrB97vUkpLOyK6UnQFOeRBz9kG5q9ZIB_UqNB9xDMDG31SVNOgIH0aqeaOwYnGjmr.mk8aWJEhD
 i6FI5pQGZZ3nx
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: 422b54e7-cea1-47c2-b501-a1b06df33dd0
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 22:37:27 +0000
Received: by hermes--production-gq1-7c58b65db6-8j7qj (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 9cf2b2b6e2cdde4c27cefa7294268e61;
          Tue, 01 Dec 2026 22:37:21 +0000 (UTC)
Message-ID: <05442ec6-729f-44d2-9035-813102d01734@schaufler-ca.com>
Date: Tue, 1 Dec 2026 14:37:19 -0800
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
Subject: Re: [PATCH v2] smackfs: fix IPv6 netlabel prefix mask for
 non-16-aligned lengths
To: Hongjian Dai <daihongjian@kylinsec.com.cn>
Cc: paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com,
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
 Casey Schaufler <casey@schaufler-ca.com>
References: <49DF0992E528A465+20261117021108.209924-1-daihongjian@kylinsec.com.cn>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <49DF0992E528A465+20261117021108.209924-1-daihongjian@kylinsec.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 11/16/2026 6:11 PM, Hongjian Dai wrote:
> smk_write_net6addr() builds the partial-word mask as (1 << m) - 1,
> which keeps the low m bits instead of the high m bits (e.g. /33
> yields 0x0001 instead of 0x8000), and stores it without htons()
> while the address words are in network byte order. Any prefix with
> mask % 16 != 0 is truncated to the wrong network and mislabeled.
>
> Take the high m bits and convert to network byte order, matching
> how newname words are stored with htons().
>
> Fixes: 21abb1ec414c ("Smack: IPv6 host labeling")
> Signed-off-by: Hongjian Dai <daihongjian@kylinsec.com.cn>

Applied to smack-next. Thank you.

> ---
> Link: https://lore.kernel.org/linux-security-module/A82C90B4956EE3A9+20260922144738.9594-1-daihongjian@kylinsec.com.cn/
> v2: Added missing Signed-off-by tag (as requested by Casey).
> ---
>  security/smack/smackfs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/security/smack/smackfs.c b/security/smack/smackfs.c
> index a72bc7fabea9..6d680424a8c3 100644
> --- a/security/smack/smackfs.c
> +++ b/security/smack/smackfs.c
> @@ -1506,7 +1506,7 @@ static ssize_t smk_write_net6addr(struct file *file, const char __user *buf,
>  			fullmask.s6_addr16[i] = 0xffff;
>  			m -= 16;
>  		} else if (m > 0) {
> -			fullmask.s6_addr16[i] = (1 << m) - 1;
> +			fullmask.s6_addr16[i] = htons(0xffff << (16 - m));
>  			m = 0;
>  		} else
>  			fullmask.s6_addr16[i] = 0;
