Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923903;
	b=2xDvT4HElRsqjcgBAjVGzeeKhw1lxmFQ95IGi0jNwXTlethKDlU6/tX7cLFBuSJgN6q1
	 KWb+EkR6LhUtHJe79sKFDPEKP6XK6T5mwWkw+S/ZB31Dj2y9jVrOyzthZHg/6zRakiE0Q
	 XveTvGfDkFq6csVpUoWf8lAyHv8IUNFx5fHo5IZn3NlzRiKZI6UOOo2eo8BY/lswZhcn4
	 f+0MSXAHFjaBJTGmeKtxh+4nIhXUyuu6FoyN70kDGtM5SER8L7kUO6PKDfDbhrQLCn+lV
	 sy/qIQgqSwnJ5A5xpZT6hQ3skM/VwuS2E4Eq78gX5Bqg8EPCqFRN6pMmxFh/MbohYxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923903;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=GCVD942uRifX66eE4y+U1jUthQ4mXIOT8n3kVknu/Uo=;
	b=jL1pBrqQT8R5cI1zdSr5sOn8wUilKo7jSMonXMG5H3N8rypV+iDYQfjzgd9qNmiL60/x
	 guwY+wQ3Pqj3fLknIy64D86zAmRMGCgos0KU9ew6mO+RYmRM7r3x3Jf1P2dnVC0e2GvDs
	 lCpOmkqxfOgJcyKvgXcKu+UQpK5R1RiknFcpIHIgPcj9gYjXpeqFBgegDvFALVwh0+AGd
	 KmmKXISEN+KnFEuh+SMhpFU3Ao3nt/OQAqwExV0VqlyJRtx9lELuk0dlCVDGsTsfHyihe
	 IZjApr7SB2HsF2aoRNumwqrdLuMnNU0y21bRT+jChi9p7VCV2m7JpOlNygkeA2DbU2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="m/gZe1fy";
	arc=none smtp.remote-ip=66.163.185.153
Received: from sonic305-27.consmr.mail.ne1.yahoo.com (sonic305-27.consmr.mail.ne1.yahoo.com [66.163.185.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9081B606A31A
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 17:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9081B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=m/gZe1fy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796923901; bh=GCVD942uRifX66eE4y+U1jUthQ4mXIOT8n3kVknu/Uo=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=m/gZe1fyurMlIX1GsQGd0iBr7404OjC16j0ujvnKaEOCIE/IhWzuQgrBhI+OIMRgqVF4Oimiv1U
 WUc3Cq++JBXEhrLja4z+e29dIEEz2yvoyVncDCohXc2hDJ9Mxjs2DJWXtkBGbphTu6AK8XuW0aBXe
 iqvlpNrBj1GvD+Fw9We9f4ULLOl+89atYTfylRFYyXjXTdf8dIVnOxv8ObK1UFmY9Iw62F+YyWNfu
 sjuUpCYZwOITRX10b70vL8Ryet08R35pQHT8lkVUvvtSmrkmzEHkWhOgrvt65pL4AqXKaayXXmxby
 he5e6MBD5Jn9c55YG9o41Q3Q2/wF2ndozvgw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796923901; bh=BXMIp+ALeMzDIGfA4zLx83sQjfHcsuNt+O0z3nmxTlt=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Njvg/8lF1UnRt+BkqwEcsJrgSow
 OJY50I5rmG/nnmUlemVd55jeZUo+/EBaTVS0b6UOC2WXW/sxoiSTq3w51yJJJ6XRGvyRctjvvJxDS
 v5EqtvwlqFJdMH/Y1wFMFDlhhy4WOZP9RWpqR03QdonXRmEibAwEzzrZNag+efjaGAPhM5FfFUqV+
 DzZNd3seOv9zMYfa6cd2URuL88gKBuLRBatncBGhVbifyDXGIJjbtrdvaUCbmKhF58FJZOlmxMqrZ
 08coZxFyTa6RqxWpMjwhxTmvevZkdJJsEFtSjfFs6QMmqeP3ekYOxTMk91a1DnfR8DMczS5U7VyJ+
 yUXP7jg==
X-YMail-OSG: rtIwB3MVM1ne2KT_3mB2LSGZIoLGVwnM7yWtI09kkgqti9H_lHUBRZ9YkEKa1WU
 4kKFEH4yfnkzapBnvVESxFR9KAmxiGaIh2bfK6kB.8YHLyfH2ndnLowmnRpsYyqkMJULgBVjVkMf
 2g71qiWHYcbv7M0k069xtgF2AtdIGD4oCn60QJo3B.U6iiYkWDBj7o2juW1qS5_H9V1LhdFLtuAC
 WV2pc7Q6dHJrN8w9.89Fzo6lXSIOyEq0s9Y9YjkqaIRnE0PDNAu_ij7KoeYPxdvlm52ZEB5wI1B1
 I7y84dknSN2ZN1oQErBnVq5KHuaNC7F38E_Kf6tqFNr6PFhk9LKmJdGbU_Pi44TJEktptaDIxReg
 WysRbdJanQCRd7DL.bfAF2R3UnCAcC_WpogtwXiZj6aVTNNpFm2xfIPi09QBJb_A4R49owHPowMK
 D5QL.BnxgztvxjwYT1cJNElOffbp_crqaAgQIg2rmfsCihYMxyIrp8xRFPTdvppUNUCmPIbqqQ.z
 PZBHj8kzGlDnQBb5hVDtE02J7pzGjtVGcbMYq3iZiMht7bh3nftpTLlt_mtBp5ZXLhnCVlAyFVsd
 KuEtSZgT9co8pfNGcBPv6wVbsDVZccal3xzc068lxdp2ZAW_OZz3lBqFJqT7mu0w8mRbnHFrPeRw
 hPnQEW2vfp0ZT6c7Np3b107wfrxV9dJ4JCfUxbscWdFeEM67HO7Epy6s1irbVdCIUTItOLXYwlLy
 ULPnZfockgs.HQGctJ.PUucuJR9SB_BUhlmFJOU8PNUY04r3gOjogWDw_1p7dVfTiq5hTao_aeDS
 ToJL_lAsEMcQ.f2i.6sC7pyhHJoG0gzcdMLvIY1lKwCg5KaUnot8CRylfjgItu6W0fyiK_c_dk8B
 UI_AimcUSfKhNyt.BTj11_1be54AS5oSdR7HRmrd7G20gbFeLRH0s1sZpn321PGE6l5mm_5dBZtD
 zXYXLdKOa.rvSU4joTq9zVhdpdhJy.u8aDLwxen8xxzRzo2dcg.Pn92GD7yEsiqqYUnx_YuEp_yK
 kXqf4YZwNyTdTDDXm.qFofpTUDBwkO8P4OPSfjSUWVU5SqACr8Vri9BAJ8PNwM_8naWq9oLfbQxh
 gNTG4SSZPHYOoD.gnr7gik.qI9KdMvYBLAWyPLFqvQIrGXpH7YIfbjmv46rgPqxaOhCTo85IfRn_
 7caYxABWDRQnKLBC0BYqWd3yjRkRnZWT2IhE7NShKoMPKG.NBLKfB_vy9Dak4rrqYQr0pFIV5lzo
 zS_KHZUNcgiNEjONAdkIPbaCLu6SMjoGKkl5Ho6HJFsK2.vp1A.BoPwBS0dyLPSjfeqZ2hARNERS
 BI9E1T8CMQo6eMyKeFMGw4fu6WDBxgZDXnzqt_Bkuj0dvf6YD.cj7L7pmmEPbjNxmrmguwoJGrpZ
 0Q1JlZuIe2yJrXycsUuVhDpTYnlvZtG38rn1tPpeoRfvHUfxdF1rnRbrWplHx4xsb9WmNJII7gNj
 azQMJwZLEZh6F9ZERvCTE9sDAIKWUU0vUzhvgZsGOnWgqRDjWyFfO9nt6ftoCxb4TKpPVDdOadFd
 J7y7pzP.exAans17cpkax_Jwr0bTB6Hv3XHhGh898LWbem_75Gk812vplztcaHJfcy0abDG1A0nY
 5M.Y3Q6n_ob7We58PDkpFnozhc1j3RfPY4SG_ko4q8Nzm4P8W_HzRvRMb2JoKGxm22b3G9bUhvnO
 IfERyKdrQUIkXdMMUrYmcBQXQk2WL_hhjQY4OpyhylLSuZ0v2UvDlZ_edroCFnfoKAtoTHVd2407
 w_2BW.tFasZY6XCWL5UWGsqrMI5lIqGImz8nKO2uXMebF2Qap8ODz9IsAA.xvn4UZmHQIXnPPkak
 kOX75sr8Y4i2dXRuSy_YqGxq4WxHWU.1buAe3fGKUoPOUnU5RK76SHPqdO.dfya1FgfWgYFkjRrg
 dEBWA5q.UJWRhe5j_V8hDNP4g409RzY0uEpQr9dPz8dMi8KcNgKFsOtcIZNsfNw8PZQjQ88KNZEA
 fRMQgr2WppAFtiixDejzyINVTDrX9AGav5OCVFdairUadDIuy6jeEnxvs.8ou_zW3Msk8vAoGorT
 n_5FKFljl2vogQmT4GimuvvfRglw9nFF6TUMLJIlhCAK4y8VMHyE6ZS.u0MbnbONneyaYkt.H6HB
 JOkJXQ5wOBqMrRdlpaQ4ZBzaP.wzDGTmIfg2yZltft3TjrNTuSvmImbFXA0tr2Qc99zMVkdCkUfP
 QRmJJB2txh4GilbotO57nlKZUGLkxB.IctigmuWAlFUIliH0kSNWiDQ8ODt1UhqVLpoS0qJsrbR.
 bJ5cEf4DS_9oqHxckCXq6xT2AbL0B_Yo-
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: 6d5687de-9c98-41de-bf20-7d6046405995
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.ne1.yahoo.com with HTTP; Thu, 10 Dec 2026 17:31:41 +0000
Received: by hermes--production-gq1-7c58b65db6-2xwcn (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID b556c95cc3b57a2c549a5cd7257669f3;
          Thu, 10 Dec 2026 17:31:38 +0000 (UTC)
Message-ID: <61b9e614-fc9e-4c4a-bce8-257ce143d396@schaufler-ca.com>
Date: Thu, 10 Dec 2026 09:31:36 -0800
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
Subject: Re: [PATCH v1] lsm: Set PF_SUPERPRIV only when all mmap_addr hooks
 allow a mapping
To: =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Paul Moore <paul@paul-moore.com>
Cc: Serge Hallyn <sergeh@kernel.org>, =?UTF-8?Q?G=C3=BCnther_Noack?=
 <gnoack@google.com>, John Johansen <john.johansen@canonical.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 linux-security-module@vger.kernel.org, kernel-team@cloudflare.com,
 Serge Hallyn <serge@hallyn.com>, Casey Schaufler <casey@schaufler-ca.com>
References: <20261118165603.2573289-1-mic@digikod.net>
 <af05da939ea7510bdce8f39a26f033dd@paul-moore.com>
 <20261210.BoPup5chee8r@digikod.net>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <20261210.BoPup5chee8r@digikod.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/10/2026 7:16 AM, Mickaël Salaün wrote:
> On Wed, Dec 09, 2026 at 09:27:27PM -0500, Paul Moore wrote:
>> On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
>>> cap_mmap_addr() sets PF_SUPERPRIV when commoncap grants CAP_SYS_RAWIO
>>> for a mapping below vm.mmap_min_addr, before the other LSMs' mmap_addr
>>> hooks run.  If one of them then denies the mapping (e.g. SELinux's
>>> mmap_zero check), process accounting still reports a use of privileges.
>>>
>>> Set the flag in security_mmap_addr() once all hooks allowed the mapping,
>>> as ns_capable() does after security_capable().  commoncap runs first and
>> Minor correction, I believe you mean ns_capable_common() in the line
>> above.
>>
>>> denies such a mapping without CAP_SYS_RAWIO, so a successful hook chain
>>> means that the capability was used.
>>>
>>> Cc: Paul Moore <paul@paul-moore.com>
>>> Cc: Serge Hallyn <serge@hallyn.com>
>>> Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
>>> Reported-by: Günther Noack <gnoack@google.com>
>>> Closes: https://patch.msgid.link/avxjfHybQBcATFKV@google.com
>>> Fixes: 9c0d90103c7e ("Capabilities: move cap_file_mmap to commoncap.c")
>>> Signed-off-by: Mickaël Salaün <mic@digikod.net>
>>> Reviewed-by: Serge Hallyn <serge@hallyn.com>
>>> ---
>>>  include/linux/security.h | 6 +++++-
>>>  security/commoncap.c     | 6 +-----
>>>  security/security.c      | 7 ++++++-
>>>  3 files changed, 12 insertions(+), 7 deletions(-)
>>>
>>> diff --git a/include/linux/security.h b/include/linux/security.h
>>> index 1e89bc1fec17..faf118b58ade 100644
>>> --- a/include/linux/security.h
>>> +++ b/include/linux/security.h
>>> @@ -1209,7 +1209,11 @@ static inline int security_mmap_backing_file(struct vm_area_struct *vma,
>>>  
>>>  static inline int security_mmap_addr(unsigned long addr)
>>>  {
>>> -	return cap_mmap_addr(addr);
>>> +	int rc = cap_mmap_addr(addr);
>>> +
>>> +	if (!rc && addr < dac_mmap_min_addr)
>>> +		current->flags |= PF_SUPERPRIV;
>> Aside from the typo (?) in the description, I think this patch looks
>> fine, and it fixes a real bug.  Serge had mentioned preferring (rc == 0)
>> as opposed to (!rc), would you have a problem if I changed the
>> conditional to the following while merging (I tend to prefer the extra
>> parenthesis, even if they aren't strictly necessary)?
>>
>>   if ((rc == 0) && (addr < dac_mmap_min_addr))
>>
>> I'm personally less bothered about open coding the flag setting in the
>> two different security_mmap_addr() instances as they are the same
>> function, but I can understand Serge's concern.  In this case I think
>> creating a common helper is more code than it is worth.
>>
>>> +	return rc;
>>>  }
>>>  
>>>  static inline int security_file_mprotect(struct vm_area_struct *vma,
>>> diff --git a/security/commoncap.c b/security/commoncap.c
>>> index 9794a594bdd9..36c7b394867d 100644
>>> --- a/security/commoncap.c
>>> +++ b/security/commoncap.c
>>> @@ -1471,13 +1471,9 @@ int cap_mmap_addr(unsigned long addr)
>>>  {
>>>  	int ret = 0;
>>>  
>>> -	if (addr < dac_mmap_min_addr) {
>>> +	if (addr < dac_mmap_min_addr)
>>>  		ret = cap_capable(current_cred(), &init_user_ns, CAP_SYS_RAWIO,
>>>  				  CAP_OPT_NONE);
>>> -		/* set PF_SUPERPRIV if it turns out we allow the low mmap */
>>> -		if (ret == 0)
>>> -			current->flags |= PF_SUPERPRIV;
>>> -	}
>>>  	return ret;
>>>  }
>> I believe there is another issue we need to consider: Smack currently
>> defines its mmap_addr callback as cap_mmap_addr.  Granted, I suspect this
>> may be a holdover from the bad old days when capabilities had to be wired
>> up directly into each LSM, but we should check with Casey.  It also
>> shouldn't technically matter since the flag setting doesn't go away, it
>> just moves, but still, let's make sure Casey is aware and okay with this.
> Casey, please take a look.

The Smack code dates from the initial stacking patches. There should be
no problem with this change.

>
>>> diff --git a/security/security.c b/security/security.c
>>> index 36365fac5801..fd6717de31ad 100644
>>> --- a/security/security.c
>>> +++ b/security/security.c
>>> @@ -2687,7 +2687,12 @@ EXPORT_SYMBOL_GPL(security_mmap_backing_file);
>>>   */
>>>  int security_mmap_addr(unsigned long addr)
>>>  {
>>> -	return call_int_hook(mmap_addr, addr);
>>> +	int rc = call_int_hook(mmap_addr, addr);
>>> +
>>> +	/* commoncap granted CAP_SYS_RAWIO and no LSM denied the mapping. */
>>> +	if (!rc && addr < dac_mmap_min_addr)
>>> +		current->flags |= PF_SUPERPRIV;
>> Same as above.
> I'm fine with Serge's and your preferences.  Please take it with your
> changes. Thanks.
>
>>> +	return rc;
>>>  }
>>>  
>>>  /**
>>> -- 
>>> 2.56.0
>> --
>> paul-moore.com
>>
