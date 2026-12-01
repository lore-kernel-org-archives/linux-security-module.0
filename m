Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164848;
	b=UBTeq9t39gICcfcBqtUG2eatCkd6dL3t0s+RjUObnrjFhX2bjG4bf/AxHeowsXqprBEW
	 dg+0L5IuoBRi/foSnCWnm+loSXlNAkIaGHAYLdQ4d4Gkgw6GIJCmDX2GTUQXZW1aROELR
	 OSpP/4FtlehvExcBLtxk5tsLwW4Ck1nx+teYanZ+Kp6qPXJesqy2Pcz6x1PCMl6sVfN4H
	 urc14veQyHwCn5eqoFKFt88MdxrZUKteZM4snIiGgw7X/SsPhFpnFX6q38NSNNKqb765d
	 TICYTHmNyFe8vci7owpbv6D98HrmEsu+uP2tl2RXHZKOvlYnS2R4OKXelJ/upG5xoBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164848;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=ttCaJ8vMElJRpfbd4T9wy5brM1PjByBoMCMZ1GGLtbY=;
	b=vatKn4K85d7xZfjJxMFTjUqRpQdwAw1ZMA/UweZvgZmMIlYhLjd2Ku+o5IR5qAR71BED
	 RXxuf3NKm15PUBe4IywY1vQbm5RVEI3eqjIrxbUB2F+IyiiGhYzVSHJxANTvpUlOH49AM
	 txxy3jJvOOEIRa0jAYT0DcXOJrKIiAVJKGFNc/p266xyXXEJOw/5FZVVEDI0NVQ0BSKSK
	 OOAmUFh1rEDEj0Mt1wRGCL0LxxHtNFVzIX/x0j2I+hb4zkQ4XELhGHGm4OKtMljDUEbCI
	 FiJe8lig686W/+K5HQOwQcIYgMNwZjpGwaBiXu+T8JzidTuO03+vWwx1Oswi3EUo0Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=RDY1QP2b;
	arc=none smtp.remote-ip=66.163.184.50
Received: from sonic317-39.consmr.mail.ne1.yahoo.com (sonic317-39.consmr.mail.ne1.yahoo.com [66.163.184.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E044C606A32A
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 22:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E044C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=RDY1QP2b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796164847; bh=ttCaJ8vMElJRpfbd4T9wy5brM1PjByBoMCMZ1GGLtbY=; h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=RDY1QP2b5Lu0hmd6xfnP6h4c8o4TeGw0oCSpBXk5tm6mf4CUe6HOAeCTh048II0DCNWoyNlFsbleSceFjF+M7OFQmivVtPTPup9NEUZs7tYnU49T4DTesDo+aNu1bL9AnABHGbFuPViFw3b41VJ+yLubrMu95M6z7f3KHpdWK1z+Jmp2PTzraT2LdgyFmbiGjOZOtdfXvCg/o8jJ/1NhLhkkEukuZXfdmZEWio+VF03vomnY9V0ZuEc/l0C9Qd/zdQGWeloiuVEjN0EgW5lXy0Vq3Ul6R1oH96a3N1XHmxl1unFPbQDO1vN6+E3ld2vwaZup3U9l9Udod8BA5+tNSw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796164847; bh=RrZN7pFgJKwg1EuEf9pT0Eqoyp+8w8Z/W50A+VGtQF9=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=YxX3D6sxW6rYzVPEA/YYNH4a3hGzsB1EhTTFXUsDn1A50vKpGQwbZq++t6IUjq00Bato4e0iI1ChJhkvxkFvFysYmwWebRbHwoisatEPdlFDQE9PRIOn2PVKofQZgmE748FBjdSb2c1C9VUOIEgAdwKS2VcEtJcrNxPeJDkyBzC0SPtGsLfV64bANu2ZcvC0+t89ow7oWn3CcaV0Tvnkk8U8QrEXLly+oe33Cu2FAMU3qzUSRwk5PzrI0rLGRpslDLMAeUigd8slx9kpQHK+f53PvaUHGp0IDePE4C6aFBgm1rLzcPTz65b2bB3IY7QMTIupBzHQBMU329tLSTvGhQ==
X-YMail-OSG: HQSivhkVM1lvfKXyHPmYQEURdKtx0fZp1RCTwGYb67zqccn2KRZzJW56yEzzzRu
 jUaXWHNCTxRdnVFjEKtHFL.nKKPmmFiG1UBlDM3R8fT9p_l4oKvoWAkH0tIu14iK2SDVNKFLy2YW
 INUBG64aUNeIISOls1oQq4I17.iXQSgw9lCDeqom7apoZE9x9aeqVwHsaGYdnNT0wNpg8.YD_ORx
 yxK2z0gMtf5_qQ6K7cF8mCDlidLA4i4DPytMxJDCDF1hBnKhvTJc6esKdp7.fVlvxuMVNZxOtmsS
 zhXIHpgnN7bdvJGFGZjuyyE3o3fQAKZ8o_836dTJ_Y_Hn3JvrGXPGl_RhHY5070XywmIiYz4_qd4
 EQRIGwTwyG73lZB7XmmvatHO9v_ae76UIKAgDyAqtg.SGonC3S0V45iPxN1Qc6dcBdW9blCZJur.
 TLwRmPPCKGWjy.4FCfhsvRDUBZRKQzUYtGcI.5jNkpPnP0qQegtV7F.amVDg7Ynbso2GqaKbwUFI
 Culzv870dUwteON5RNFdRf9Zht67KTvXaZclj61_1dcHZZoj0regEVAvargrUW5Ym4NYkMo05VJ_
 H5Xz_FnqLspwLXBiArh000Ecq3Q2kIfXBbu_Kn_ALCwTj7jtCZ1nuLpQqGLmAMHkpt4FMoUdeT1K
 _NGGrFdri_qd_BkWOtUdri6jZyfYQaAFY.9fxdtQ6xFjUYgPjuZGZIvLGAd2UNgaF.ftfi2PUbZ2
 nKmPErJdt6pftOj10evSpiun842bI2DjkJ57pEOktHH5psJ_nhUq6kV7By6lknV.QD2gCST7tfjY
 V0TAiDfM6tiCXT4JDS4xa2kn.zZ0xImISm6LOpfNm5COZy6qyktzWt_SMeQhy735OYKwsjzLWt44
 votLCAUN3FovSPJJAv4tfzzloXbsJcF8dlsOXxzqv8uzMKx3oAteTtNvdfUQ6DmhhUBosbGJqyps
 fsTXxZ_IcgtfWpvptzywJIz7uXJ9VINKZOhjcXmZcg91GN88WN0ZmeY.q_cQosq8xcXye58VcMVa
 z8zQTl6gm9H8iyF7RlKM4D.5btYKFbaRazxEXx7JeQO9s0qbQD8SZEAHoQQif6IoDZbr.c.E963S
 G2LGvkorpS81cGY8..jt9NWVAU7LhTAl5IwtL6kUpLHE.2kkdwKrHpPcRFz0y0zRBfasxAKYkHO1
 lxY1RndvaC9Fi8mvtI9lSJ3Js8ZZtkOKnOQTxMElcbuvnFgQRKrlbNDymeV3giXF6yFJfxaZesxq
 6wjsbDf0RAJPDmPVO461OOJy08xw6lwOHFTi8oGPRVFfuoQlwShwk5GkmUbhH08x9Y_pG9jo6wZN
 YUqVQvSRTXG3_chmfh2EjijoLFUMn1tfcAe0m_5PmRJ71l0VSRPjA5eowqYFsTWsWN2srLSgDQN0
 VzVid2wxKqj_orsq72d.npZlyoZIFZVxF8u0hhyldlXskAAJctAJVjc3l4FbGbnc2FNC5IBHok2E
 T9ypucTWBovchFBGLDBCXWfmYRCXxBd_ryCJBw3EZ2cdY4v.wtm41Ssiblb7h0c4MLUgkdpYKcAe
 8b.4ZRb3Ucs88lPp5MFK7GA1IrIoY7fcQM8ihov3A7kc_2tfMaKhwp4rBQF_jZFAl5cbFQomxaTA
 69WNHDI9PCRle9H9YtX_ch8mRLex.n05Kzpj.6oykH9zfdQ2XjFHdPqZ24AFfIEY2HxRAmJhqYTI
 Vw1h0_WmG.1sp12F_fNPX_zHY721EU_trI8W5mwdT8cxVm0vjQ9WRV0WRC7FNyZXYk2BGAeWIQC3
 tyH9KiMkHg_w4j2kZJcQMP4sRGVKFLxc6QXJkyc8IdL_Ey5PRsEcx7jIoRwdAiVub8_k0cOCOrde
 s0EPkFRL_qhunFMJDyXrHC2DX3MnlvHlvRInjyyT556Kr2hAzEdPL8SwIeRtqUmx5.1Qc5qdbgo9
 B88hes6jPL_77QSrMsciHgxG1I.y29hiOZ54POMXCtiSWPEzSfBiWgGU2Kg.nfg8Af1NLBKAxhB6
 WLCnyuK0N2imd5sbtXSAX_zZLB5phY2_O1_OmW5NCspw7C7n6uufmCodsyh3tnHA5hibWSyFzgcS
 9wZkVk5HSbFaaqhjRyxtn1YGmO2LnmUHYKBluYXY9LV5uWI.G8e4Ja2UcHAf232EoFogPu5monsN
 gsfNxhn4Fn0wjPWFHrOxzHmBp2FWDGi9TGPNdUodP.X42MEep2YJYru8xqwbTQ8jL8TbSmefChOG
 Fur.Wdpwcil4m6HuqC7TdY6zSZsipVG0VONC9wXQ4rMg8id6fT3aItNIzyq0_xCmeaceMPMcDAof
 EE0VHwM92wieDoBoRv5jrNSizOCI-
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: 52df2894-f012-486c-b804-f8ef50273367
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 22:40:47 +0000
Received: by hermes--production-gq1-7c58b65db6-gqclq (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 9e8bae603ab45b5a716ff8192b4f80c5;
          Tue, 01 Dec 2026 22:40:45 +0000 (UTC)
Message-ID: <141d6529-2717-49cc-a042-f0ce64499c70@schaufler-ca.com>
Date: Tue, 1 Dec 2026 14:40:43 -0800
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
Subject: Re: [PATCH] smackfs: reject out-of-range IPv4 octets in netlabel
 writes
To: Hongjian Dai <daihongjian@kylinsec.com.cn>, paul@paul-moore.com,
 jmorris@namei.org, serge@hallyn.com
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
 qinyungao@kylinsec.com.cn, luoqiu@kylinsec.com.cn, liudalin@kylinsec.com.cn,
 dengyingchao@kylinsec.com.cn
References: <FFA41AC93858A96A+20260921014555.20351-1-daihongjian@kylinsec.com.cn>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <FFA41AC93858A96A+20260921014555.20351-1-daihongjian@kylinsec.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 9/20/2026 6:45 PM, Hongjian Dai wrote:
> smk_write_net4addr() parses the address with %hhd, which silently
> wraps values over 255 (e.g. 300 becomes 44) and accepts them. The
> wrong address is then stored and passed to netlbl_cfg_unlbl_static_add(),
> so inbound packets get mislabeled and policy can be bypassed or
> connections wrongly denied by a privileged misconfiguration.
>
> Parse into unsigned ints like the IPv6 path does and reject any
> octet above 255 with -EINVAL, mirroring the existing scanned[i] >
> 0xffff check in smk_write_net6addr().
>
> Fixes: 6d3dc07cbb1e ("smack: Add support for unlabeled network hosts and networks")
> Signed-off-by: Hongjian Dai <daihongjian@kylinsec.com.cn>

Applied to smack-next. Thank you.

> ---
>  security/smack/smackfs.c | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
>
> diff --git a/security/smack/smackfs.c b/security/smack/smackfs.c
> index a72bc7fabea9..845660cc3a7b 100644
> --- a/security/smack/smackfs.c
> +++ b/security/smack/smackfs.c
> @@ -1169,6 +1169,7 @@ static ssize_t smk_write_net4addr(struct file *file, const char __user *buf,
>  	struct in_addr mask;
>  	unsigned int m;
>  	unsigned int masks;
> +	unsigned int octet[4];
>  	int found;
>  	u32 mask_bits = (1<<31);
>  	__be32 nsa;
> @@ -1198,17 +1199,26 @@ static ssize_t smk_write_net4addr(struct file *file, const char __user *buf,
>  		goto free_data_out;
>  	}
>  
> -	rc = sscanf(data, "%hhd.%hhd.%hhd.%hhd/%u %s",
> -		&host[0], &host[1], &host[2], &host[3], &masks, smack);
> +	rc = sscanf(data, "%u.%u.%u.%u/%u %s",
> +		&octet[0], &octet[1], &octet[2], &octet[3], &masks, smack);
>  	if (rc != 6) {
> -		rc = sscanf(data, "%hhd.%hhd.%hhd.%hhd %s",
> -			&host[0], &host[1], &host[2], &host[3], smack);
> +		rc = sscanf(data, "%u.%u.%u.%u %s",
> +			&octet[0], &octet[1], &octet[2], &octet[3], smack);
>  		if (rc != 5) {
>  			rc = -EINVAL;
>  			goto free_out;
>  		}
>  		masks = 32;
>  	}
> +	if (octet[0] > 255 || octet[1] > 255 || octet[2] > 255 ||
> +	    octet[3] > 255) {
> +		rc = -EINVAL;
> +		goto free_out;
> +	}
> +	host[0] = octet[0];
> +	host[1] = octet[1];
> +	host[2] = octet[2];
> +	host[3] = octet[3];
>  	if (masks > BEBITS) {
>  		rc = -EINVAL;
>  		goto free_out;
