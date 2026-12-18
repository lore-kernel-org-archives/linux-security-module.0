Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589448;
	b=iBbY8/uzeP1rETGY0MwZ1d4B03UrrfSK1Hl8/VvT66B7uBGlVPFZbLnKY/on2T6nO/Dv
	 ICcOItw6nT/zHavqcUTmkuozVHUhjbz0bVS+Q8cMhbUqmYijrTdSEVzJbXGjBlfPnKPnf
	 bRUFC/iYmvGtnPS76ny1LQs0nlrZQ6rGw7i7s80Q8NhxAyOj+YB5O8uPgJw87zjDuJ0oD
	 TnRJ5FKIvGU1GEhKPSLduQQ2Or9kpHL9HDEaCxUhySJZn6iud6AWU44EDf8bOcGHJJ6+S
	 5Jp9kuR/ehA83GBOg6Ya1wxLgMeprn5NAwx39gRtb1YzsRjFCHy0aRTMh0jMdWT+Aiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=duCy/4mi5oBm3PjU4vnbozvz++lRRLYGTdgsnd7NeOI=;
	b=zVcuVvMi1kK+02CAX6VxWZmxuPaq/btKkVALKAJfZm2PpfIm/D7fQU8q7caEnkjKiyXq
	 qv3yd9G+Bnp35/bMy1wQZcnkcpYUK9iaRXQOHdyV+uajGNVQGuCpbKtqvIx7/gFq7Mnrp
	 vPawIV/iFB3MhCImMo4O75x+eM87eJC8BqJFJpyEWIUEdcZz4O+gwYFqnG9bK/zsD9AW3
	 dNyl9D3NYDlfe6X2UgfdR/f1z42qP4FojPbuUDdxf4RmG5ImwvChyc7LGzHgzezOw/bBG
	 uR83tOF6WoVNc+fuPtJ03ZEixiTLgYkdLUB++vfIiReidMoyGT0oZD0l4MBoAcO6YnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cvG+3wo+;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276FF606A337
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 10:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276FF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cvG+3wo+
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so10543265e9.3
        for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 02:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797589446; x=1798194246; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=duCy/4mi5oBm3PjU4vnbozvz++lRRLYGTdgsnd7NeOI=;
        b=cvG+3wo+bhO2b2jWVXGF4jZ0A7Axp4O57yJgfhNBlCf1hzhWclza8jLaK44l3p6yyT
         Ds9DYWOvi3aBJvU99TtQpMxwLwIEfT9Cg9aYhz0P6NVuZR37evj07RfYSOkggQi9mpGo
         NuOVXHwWwrzqJ+/bCBIz5uyQfB6Y8QrvolUwfFhAVwqQDbDDCskaYE+bGBaIZobl5uqF
         VMaqBfXzmJMA1hBvZPBAwxp0vrUZf/sngWcjbAjfO/CcLdNquNPzfHXw+0MWY2kCKLnQ
         Tuzion8PRjMiVE+Rgi5va+x7ylhgCGchIIkJKZ7APnEht3nHFwFfMAdq03o+CjA3ePza
         sOdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589446; x=1798194246;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=duCy/4mi5oBm3PjU4vnbozvz++lRRLYGTdgsnd7NeOI=;
        b=bLr/VcjsHbxl26tNmifgCNwkjHR/ahHdP9nPVFpBwA9jmkNJ9LKm0fQ4Q5DxaJlPyI
         1sUHv380pK+usiCxw430u/Z9DelBS9uVpa4Dp0W1Y5eESA70PCFGjJkZtwr8GA3y40FO
         7/Ytu2tSlM8Wzebgrl/WD0gUCNGZuaBySZPPpvXPISjUDpsGEk9ycXD23y4n93YviYVR
         fsohcX+FZTRjb6yIffjUGs0B6ote6/HdekZ6E0DzcE2Y0IohpXEDks934q6Ls/Qdq10S
         2ZjFUCtShOk2QhBzhGSrnW1fYK+V+J33cON8Yp6FZxlx+T1lLkUes49lraRxWaznZDao
         04AQ==
X-Forwarded-Encrypted: i=1; AL+hErGydeCzn0Pkx65FQXTxFSJdbr4qNFMyF2qlyMovST9eMd2MmIFypglIRTgKfSmmKYfFm/2ePpf6phCDI9dxcKmNIapanUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uECYmvFSAYKQvBVQf995EUmKoA4ZuqVV1Qh4v5f2QSo6F2X2Zbz
	9wN9+esqqxnZrmYMT3cVp48/hew6ExxO4ozRTB+J15xuammKF7nbjTC9dIGqOR49hy8a
X-Gm-Gg: AZFdTZdGGyesQNlp/MxJTRQ3DH9juCl05a5CcWOKEItmcKHVmv48qBgODhC8+Szm3Ld
	AR2nOWOW4GfT5ViKmyP0Lfw9uVFuHe3RqDGOFNGgJIbrisjGFt7J9ngDOTSAmB0I/FwgIBYNioe
	AJm7h1/SHJVv4OlBvPYr1EmRRrCJeRQX8xqXxwRvr4m9TfMSMd5e0LovEbd8B9nSXXgwyduYSDY
	rYJ6/PcqzQP50qczzbmBSB9kG21nqjByhaf+PgFOkSPpFZA7oPwYEEp3NHnDPkCOtMr0xZjuzyr
	8f1WC5yBjN/mE5F/2TNbfuCn+vOusL1kwjfhDPlz2SfWfxL65S/45OAjPjNdYwiIpSZ3igtaBvK
	bT1bZaPXRTLO35YQats6hGsJfUxBaF1lF/xISAp2y8I0QH6fFNi29Hj1mpSq0wLf7u+OOSmim/q
	mEj40Ch6hBSf4HjUm8N/MRq+XT7b7FgX2mEyiGcOWPBfDK9nG4koQEKWbjKIWLQdL6DURQUSOM+
	N9BORet6K4QHV0Qrz1iIGswLHkO82RuMODrPvq3KWiHsETePWC3hjEeaN6jlJ/hvsI+xb3brCDy
	FA0ZnuGCXzsvFLUqM2qujDUKxY7yFAjxxO8VIAG54Bu40sGU3XhGIwUZ8VUSMR0nFhtNRNmS/vW
	10922/u6O
X-Received: by 2002:a05:600c:621b:b0:4bc:2730:fb32 with SMTP id 5b1f17b1804b1-4bd9e0efdf2mr78759215e9.9.1797589446568;
        Fri, 18 Dec 2026 02:24:06 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm31561835e9.2.2026.12.18.02.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:06 -0800 (PST)
Message-ID: <b4469c3758d313a96431c11491eefe763843147e.camel@amutable.com>
Subject: Re: [PATCH v2] ima: don't print the raw value of a kuid_t
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Mimi Zohar <zohar@linux.ibm.com>, Roberto
 Sassu <roberto.sassu@huawei.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, Dmitry Kasatkin
	 <dmitry.kasatkin@gmail.com>, Eric Snowberg <eric.snowberg@oracle.com>, 
	linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 11:24:04 +0100
In-Reply-To: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
References: <20261217-b4-ima-show-ids-v2-1-815be5f27d3d@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 10:34 -0500, Josef Bacik wrote:
> ima_policy_show() prints the raw values of kuid_t and kgid_t, which
> only
> happen to be the ids in the initial user namespace.=C2=A0 Use from_kuid()
> and
> from_kgid() instead.=C2=A0 We have these helpers so that we don't have to
> audit
> all the users when we change something about these types.
>=20
> And this prepares such a change.=C2=A0 With isolated user namespaces a
> container
> gets all the uids and gids for itself, and doesn't need a range of
> the
> host's.=C2=A0 kuid_t and kgid_t get 64 bits for that, and the upper half
> says
> which user namespace the id is from.=C2=A0 So the raw values don't fit in
> a %d
> anymore.
>=20
> No functional change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> v1:
> https://lore.kernel.org/all/20261215-b4-ima-show-ids-v1-1-ab25149a44c5@ba=
cik.io/
>=20
> v1->v2:
> - Said what it's for (Mimi, Serge).
> - No change to the code.=C2=A0 from_kuid() does a bit more work than
> printing the
> =C2=A0 raw value, but this only runs when somebody reads the policy.
>=20
> =C2=A0security/integrity/ima/ima_policy.c | 18 ++++++++++++------
> =C2=A01 file changed, 12 insertions(+), 6 deletions(-)
>=20
> diff --git a/security/integrity/ima/ima_policy.c
> b/security/integrity/ima/ima_policy.c
> index 2dc1d93aa768e..46e08a0bca667 100644
> --- a/security/integrity/ima/ima_policy.c
> +++ b/security/integrity/ima/ima_policy.c
> @@ -2221,7 +2221,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_UID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry-
> >uid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kuid(&init_user_ns, entry->uid));
> =C2=A0		if (entry->uid_op =3D=3D &uid_gt)
> =C2=A0			seq_printf(m, pt(Opt_uid_gt), tbuf);
> =C2=A0		else if (entry->uid_op =3D=3D &uid_lt)
> @@ -2232,7 +2233,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_EUID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry-
> >uid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kuid(&init_user_ns, entry->uid));
> =C2=A0		if (entry->uid_op =3D=3D &uid_gt)
> =C2=A0			seq_printf(m, pt(Opt_euid_gt), tbuf);
> =C2=A0		else if (entry->uid_op =3D=3D &uid_lt)
> @@ -2243,7 +2245,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_GID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry-
> >gid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kgid(&init_user_ns, entry->gid));
> =C2=A0		if (entry->gid_op =3D=3D &gid_gt)
> =C2=A0			seq_printf(m, pt(Opt_gid_gt), tbuf);
> =C2=A0		else if (entry->gid_op =3D=3D &gid_lt)
> @@ -2254,7 +2257,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_EGID) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry-
> >gid));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kgid(&init_user_ns, entry->gid));
> =C2=A0		if (entry->gid_op =3D=3D &gid_gt)
> =C2=A0			seq_printf(m, pt(Opt_egid_gt), tbuf);
> =C2=A0		else if (entry->gid_op =3D=3D &gid_lt)
> @@ -2265,7 +2269,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_FOWNER) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry-
> >fowner));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kuid(&init_user_ns, entry->fowner));
> =C2=A0		if (entry->fowner_op =3D=3D &vfsuid_gt_kuid)
> =C2=A0			seq_printf(m, pt(Opt_fowner_gt), tbuf);
> =C2=A0		else if (entry->fowner_op =3D=3D &vfsuid_lt_kuid)
> @@ -2276,7 +2281,8 @@ int ima_policy_show(struct seq_file *m, void
> *v)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (entry->flags & IMA_FGROUP) {
> -		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry-
> >fgroup));
> +		snprintf(tbuf, sizeof(tbuf), "%d",
> +			 from_kgid(&init_user_ns, entry->fgroup));
> =C2=A0		if (entry->fgroup_op =3D=3D &vfsgid_gt_kgid)
> =C2=A0			seq_printf(m, pt(Opt_fgroup_gt), tbuf);
> =C2=A0		else if (entry->fgroup_op =3D=3D &vfsgid_lt_kgid)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-ima-show-ids-75961dd6fcc0
