Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164894;
	b=bM+BqEZWNOFoseovlHvczHE9u8tX417ZCvUHafKGjUDOls1Ai1qLb0IU1nYkffET0m6q
	 culKhr0ZT3RrpN63FwnFedlsnYfjKrIayHqPc1wDYYtMKL0o5gcE+swSSw5KhdTtki/uq
	 bQVJP44chCS8kzpVAn3BprLX0SbIZ9Gt2YlDKoWOhLcPafS7Bhs0hNwttLDygCH1hOwMv
	 +kJ+LVskEvD/K/7BJ3jqsvFrQqH9UuWsmKxOk7NjCLpQZHVzkwhjuvbDWLZkA/EktSxpY
	 gEKTOd0OMMp6lain8cG8wmFFckosVLG5oOrmPnMUlo2mraV7IA5xvMvkWKbp0jmVz6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164894;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=QH6OdZd+cOQ5snBi2/E1HmAW0ngyZmxXlF8GeDN6d1Y=;
	b=peW8pbkkuon2C1vnKKGF1m3ZTqf6x1+Pi9NNBMQgQXpZ5kXRC0RYpS0oohp/NpdgYr9H
	 enPwHwXLfDGwtnnfJqstx8SLopUO4F3x0X1eF9JUklzMkr1FkOYwrlXsFd7uX8EQeo1QW
	 HA/nxYIl618CGMa/I+TT1nPSWxIZuiDkrvKyz+6OjNh5H8AkBfXo7G3MCXBEdp0vPr9Uz
	 4PwSsK83g9V6YE7e+nElb9KOHHUtD4W8daL1xiQeAmT5wiQH1zq3xGrU9pD3TXmvlEFGt
	 onFa12HjHDGI6ORy8QkxthWDuVF10jS3mogJbKhLKhm30RKRsVpO1OXQIloGJaiGDqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=aV7QL+Dj;
	arc=none smtp.remote-ip=66.163.189.90
Received: from sonic306-28.consmr.mail.ne1.yahoo.com (sonic306-28.consmr.mail.ne1.yahoo.com [66.163.189.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38D0606A320
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 22:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38D0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=aV7QL+Dj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796164893; bh=QH6OdZd+cOQ5snBi2/E1HmAW0ngyZmxXlF8GeDN6d1Y=; h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=aV7QL+DjxPOhu895CkxboQJzK4pILBJKcsaZwWtTz7wH98COY0dmpsbgQqCnu54NiR5rfT6i4/2qsntVWumBKHOHJ3X4/b9YDfDEaIERFxTCbaC0WywROmYO02fRN7MejnmMmy2TeDZwd764upwcpTUXQhUiJqLWGpDHy9xWou4PROm7XRTYLfwVC0xMpKp65JLSvVSKiC04fDInblBCZV8osYKAXwp7qSL1NpK9K6PNm7qWj4BKh9mt6meczdyuksAH2IDJm5mOi3mrChx8q2wKrCKEaP2d18S55mMAkpxZ0p/ttgXK3q9gwohDWmHrfVyqNsdghlNzhhX1KnKU5w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796164893; bh=7cl2VkJ1O8wsEGEPSSEQciQ5bc4ywO4L/8tdifzHrIG=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=hUkbjorit66iFINjM2zliiF53gBdZhEtG2U3U5PujZJ6KEBJDf2hHnKvTv+lujJe+9fcePPFMVuTqUrHmTOvnRaHIrk2XPRU1DXcvISLoZ1CHWUEcdBuR2mmB7B4kC5/pYnXttwLDKddd2coZnOmNCsTty4NWHyyJ94wvXyUQNDHDymTRzQUpUQ/0yzPlrhfMBhHDXU4UCagPWfYsKJQz/HHchNfu4TS4SQzYKOeXDi4UKPh11TciYU/K9y2h3IH2C8/OypsxfqlVgS00Ob06N9NAx/fto7gp7BJaNYdAI6oxRkjCoo4RJ01mFZZQErKaoUY4HyuQKrh9Gs2mPS6dg==
X-YMail-OSG: z1UQ0OoVM1k8QLaoC2C4rRM2.Z4IInLXiUGO0YDLrlMSHxW3sw70jnVpvHrPQ_7
 AKR7GlCateV9uhQNaZ7zXs2tkW9RXgq6rB.ekVpR5m34kijbUrTMc7A0Bd.JcaFkI3j9msDQdIRi
 rxZ0pAxqapxg2lFTjR7Xg1xvL0z5feAUWzxpcO2Mbif91J9eV0DHCbw0tjYzV8jplBi3Hz.gKnti
 Ax_zxH9WBjmr.5K5lQzTgbkPprOWht2bwSrFHxAE6OYF7jhktyNV5_kJmYDu3GtRvwETTXpI1AVV
 7cyWGELlTOfswXiJ53o_a2qwvZKxm6ymppcBwYNpMx_hYTQvFrm4T7AXOtzl8lVim6NPBq9m7ms3
 uxs3yOSzScXW149PF6I8ctirXAeH4hksUtMo4AmeQJQJM7bdsRhqvtcAQKRBw9AuadAAB0xGe.Oe
 nG___ygRgZgdRrQcfs99cv4XifMHEG5Jipgpmxpw1a4_7X0Ws4.9bNxunMStYEMG2WSusoLAgggj
 fTMShDlAEYmq.QzJEPG1PHzhWIMYbmljMGQIr1_OE69lgfsZ5pQ76lju8YBwgq5W.x3pkhG496Bm
 89kg0vqmbLML4_fetviP3kOrUpqBVVXK3uhJngrCBLVCfJ1DMtb7NAYOVvGkLaQmXw5VMREGFSKC
 O0Mo7JvgkwpAykB9AmuzGusANuXtCqgctCllZDKv0Y0muIv5ecWrabYytJWDOLemIWFzcZmCfego
 48GfhNO9Hqu9.VsRmKyBQVGLN0tlJTb2lT1Cjsspdy15nhQc2gE2dAiojBLxs_UW2haGK41ZT3LN
 Bxp5ryQeOI3WCRoq6VZSssykxsZXUcobrshBNjvNDu3qVRBtCeM0YqHaTMhFYzVA7e_OOR7YV.bT
 ktUY4ttxPnsAwMTc4E1fZjmfXa8APQuTS6wspAkEo78EWiiUhLf2dRP4kmSXx8RN8ZyoV2wT4sQQ
 LMQeQWln1qY5c4KUoNRz1IWmvKXHwj2myPp1mFmeq9hm6.poWPVaWt7pKsmEvEvHcFCRFq_ssw8r
 ubrs.fsPGbQTEAzf.nlMt_nm1RB4eTLCsX_HVRAoCL1rXBfJPAYDF1u.2T51qP07xFNTxeI6AZnf
 mhtkjtFf.JzoAeHiimCXkbiw9oFrusYeziYhhYsxeyKz87qMcynD4YluGshhZCR854ZbGS6pKqAf
 w0YGo99_T7GCEgDHrvVWhhPbnTp0HMRB2.hqLZUuZtdUk100xUFkBZGrMENF4pY2e1k67wtkwhG5
 hrdau.rdi1lzbOH5S4_lltxqYwIudok_yDcKyqO9VnaLu_lhsqgAku4vu1NpH2Lk90_9dnfCs0Tr
 cesOHZ5uGMDXLttP6s8J3AlPc_U7QqDAt4SjBa5goWVIb.An.kJnALgoooKAo.yOfl7kqVCE7wwQ
 TntGuYsQDKdkPHGMhWaxh3p3UE43IrUPWxjm_cqXpsYKn7iBihI7Ifu.qZwU9JYFHnYhxRUrQeFd
 MXg5jZMx8jea8e3pBRJ1DOH1QTDFRpZKTV98e3t.WfSqBGRl81c.QyBHY.vvVrsRV4KHUzy3CG2w
 TuxFXcu6cxu9Mu_S3DNwTVIl1GJYHA8bGyossyxIqdvwyOwbPGqieyrTVzO6mnt9xOHSh6vNtIer
 gv0Pxl6OQ5kk_TUZ4IkPrzerN3sZIvRrbR68XioMX7.dgTf2OllYg0QLbrDxb5cdM2ve_Qr.DYSb
 aBcddG2bMIMssudQOMlTk_z56ABFMhuFkZ.3koQ03MkSkNbG_qbokznd80xX32obULSClIfCer.5
 4dwyZb.w2hVTtixzqPwsCZaxd4X069ks8neFw5O44sivEe7UBfHc6ohlTMZbn3J2B5l11k0dFjP3
 7FHabI8cRW52P3_bqnQocEf3KTH2fLnxWIMx9oe2UArwqKKpoQCQ.tW4nSR7WDwv0RQxZNpqy5TA
 gJrmFECz0727UAVucYrLIGOuGvLnO.mIxWFiwuFx86mYfDFWeHsuPocY7xr00g1qK5Le4IAGasGa
 JZJfjm5Qo1qa0k19S3zVY6OT9HL_G6vp5oGY4CCUNAhG6CNXvESQTk9CU3ErS4uIYEnRgzsYbqCP
 ckeSGvbc22tR2nmX9tFUxQHr7L9YLLrUU0E6E9WEME71V100wBHbA710EVCVXM.peY2yaz.5Mnah
 oMJHKgegNN7uQunFDZeN2.jny6d0jh0I04hxwrR1b1RU.yQSRlaVQFYiR6L0h3Hd5J.1Zj4h.JrY
 1sasnFyxD.0i7BDDhGVqai8tfoSC8yohopmt8fwfPiVwuj5TVKRnAlAkmUVrJiAf3oyEI2WHKm5Z
 gO1WDI2bNmw2zRsAwxfmOporb
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: 1417906b-50a8-474c-a8b5-a0539d2f764a
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 22:41:33 +0000
Received: by hermes--production-gq1-7c58b65db6-4ggvm (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 75376469efe40c20ec897254d1285654;
          Tue, 01 Dec 2026 22:41:30 +0000 (UTC)
Message-ID: <e08a59b5-f5f8-4b71-9f52-b9847150a33b@schaufler-ca.com>
Date: Tue, 1 Dec 2026 14:41:28 -0800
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
Subject: Re: [PATCH] security: smack: fix typo in kernel-doc
To: Manuel Ebner <manuelebnerli@mailbox.org>, Paul Moore
 <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
 Casey Schaufler <casey@schaufler-ca.com>
References: <20261111191548.538644-1-manuelebnerli@mailbox.org>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <20261111191548.538644-1-manuelebnerli@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 11/11/2026 11:15 AM, Manuel Ebner wrote:
> Fix function name in kernel-doc, fixing:
>   $ ./scripts/kernel-doc --none security/smack/smack_access.c
>   Warning: security/smack/smack_access.c:593 expecting prototype for smk_import_valid_allocated_label(). Prototype was for smk_import_allocated_label() instead
>
> Fixes: 674e2b24791c ("smack: fix bug: setting task label silently ignores input garbage")
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>

Applied to smack-next. Thank you.

> ---
>  security/smack/smack_access.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/security/smack/smack_access.c b/security/smack/smack_access.c
> index fb85356266..085b75ce6d 100644
> --- a/security/smack/smack_access.c
> +++ b/security/smack/smack_access.c
> @@ -582,7 +582,7 @@ int smack_populate_secattr(struct smack_known *skp)
>  }
>  
>  /**
> - * smk_import_valid_allocated_label - import a label, return the list entry
> + * smk_import_allocated_label - import a label, return the list entry
>   * @smack: a text string that is a valid Smack label and may be kfree()ed.
>   *         It is consumed: either becomes a part of the entry or kfree'ed.
>   * @gfp: Allocation type
