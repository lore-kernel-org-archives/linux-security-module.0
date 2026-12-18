Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589393;
	b=pgol1it0GCqqizld5uWKTYX8E3S/SBsxoAlfzCw3XcfbPnVM+yP1Ak7jp1dzIwYCZNR6
	 YB4IHiThJRt1WPRnXvuF8I0p1308fHs/UVWOQ0rWFlVWuj/5CKswbYv/3mVKkoHlpKTHp
	 TuN8RI1dcCsc0brAZzC3rG5UOX1um/2dWfOP3BFDL+H5Zc270IQchYLomdV3+hdENGo7Z
	 hj8KD//WAlOEcbKNQ5bpJ4zmSTIaSGlnBJ9b/ioj6GEbs7/wvI1GlrEKl22LhjG8Xkw/9
	 9guGBcWcA+thx+NJ5KtubpnHlwskCOr0Cluvx8iKuk8RBuw3cV9KKzkkMVZPgn11Zlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Qodh0wOWisVxnOJAGrHMKvTidxGVZCruEa9I6iB/Jr8=;
	b=z5l00TnQkEbuEPltLE2Mn1B4K+LMX9ERs5XLOIrBvJSlDwcenE4IBNIeYbn6ant79eVE
	 83MuFjicUoLtudSrPxFviOE8gLAyfptkkGZHcEYxc6gx4dT9XgSWZ1PkFHTXs7orTMKTi
	 j/82SSCu88aUDThDiuKEO98YkcEoSXz7t8Po5tzDD/IT5wiyqNoS8NnOCpjuKC5EUmi63
	 pC8tp79Tjn45p9F6CTV485m4huh4gKmcL+cBosGaB+97oxiWahcxh3puSwzIfxTIgaaBi
	 ojIw6hBrUbE/DWTGebgA3EsCVmZY2f5xslCpOtyKFMxMTKuXdxdLTgo6R5N+5EE9P7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W55s3zUo;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DE8606A6AC
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 10:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DE8606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W55s3zUo
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd84544573so13671405e9.0
        for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 02:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797589390; x=1798194190; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Qodh0wOWisVxnOJAGrHMKvTidxGVZCruEa9I6iB/Jr8=;
        b=W55s3zUoyvqDtV/audPZeo3Qqu9vIOrdflEvx1WpxMgZP3cN3992JGGtkMw1ZcR23S
         nSNFZjU/k6Y0ktGp9u5/VqWgbs+LtbmQf1JOPIOkw44JoVR2AmV8aRHevwR5wKRsXNAK
         i+PqlsMdsA1wlqGG8QrfkrlGa3Lkr7/rCN4ViPs/01iGyLIRAbKvZ20JKqZ21/RzdyeY
         Ffu34A1CxG/AxXBm2Ec3KqVyEMGz0555MsTAkd5sGzEtdhj+dyuUntOWImNsc5CnuPau
         SS/obKkP5/OjJXFrIy6OD3gt6N3TaWZbwaRozeB3hfzdtyYuARjoLoNbfZORg6/Y/EL0
         2zmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589390; x=1798194190;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qodh0wOWisVxnOJAGrHMKvTidxGVZCruEa9I6iB/Jr8=;
        b=TAXMsnaoJHxsMS1eXUOC/TH6g8LBPMuV7lCLv6FCM7wHon5YUJ6PWp4qq05OWee+fF
         hu2U2S2YG2tWr5DRiz5HGRt8uW+2RH8P2cDsDPT4B7wFZjfU5bUMB+jd9QquwBu5A38R
         d1ftIIwqmT7OHdJ5PJxSz/xNa198oIq4M7ssWGDMgh2frXbCiu8ouq81rUsQGeDje0dj
         YH21byuPRytlug+Bxj8ruoY+LWhTel9gi/utcE34STzJnRrjElU7OrV+Vxs8lmBt9wnn
         Vfldz8mE/aA+n6+/AoSEcn7tw1vnhe8nxxatbjgdZr6Y/2hbrK1BzaQo0VCl/kRHLn/b
         UJQQ==
X-Forwarded-Encrypted: i=1; AL+hErGyq9LYvNA1oCFkbTDDhzc3HVRrtWUioeXITyjJu6JteFNvFT9nrXNAoeUuTx0h0kFaHRs7BLLbFHlqjlP9MD3krHYyKDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNsauTlTV9RJ1EFGiOGgwgUyf+52hszJXsLR2YfWQRe/WAdQj3
	uIJroUtfcfE8seeKcm3SBPgf17ACokXosqM7NS005k9l/+IFm/0oc5dI8uLoXjMLF/JK
X-Gm-Gg: AZFdTZevtNXwWOsT/zG5aeIMUsWZFPYSSKMsLCCp7Q/IVJjM9VFVET3WooWhHLqjkVO
	Ftv54o99HAXivcN7/a6M0zNOdIvosJq6WXg9QJR2mhkXKqhW0hiP9q5X/Q/R6/9GTvLkBx5A8tr
	ux7TEkFq5J5jefxItNrlH/9IeJJeEGoMD8QXe7qzM3AISYQ9tRU5uuPoTc1/4hkqP2S0rEJPchq
	Do7bnEXOxepTaRygiKV9mZ50+jLXuzSfIa71kyXADUAUL84gyk4lztyzQzNQDK0wCd63QPn2F/V
	Ah8ot9mTo2m+89aJ46KRGJPhW1qm7vi7JY6jATTreuTV4dP2MVkKr6cRAQawIs3UOBhMlZT/A5/
	TN+W8wAVaUO5SbOmacRXu4R4FmtgnruPJuVCgXIKLZUPqFwjxqu8ZtQ5qgahFXOmEZLmQLdN4UR
	ToS70J4qEZSUjN04yBfN0mDkWF3nYjEafORYqDNTyAv9rt85zXZ0eYnclRJgJGS8yEy+ts7oLqi
	a4eFD+CaG9aERxeuq37G3XM1MqalsRpDfkMLC1MUvQiIhyOsLUqVj8vhQWR7MQmq0TQooWqy4yK
	tocN2HHfNV6D3p9kuz1QsDGFiqUZimafBID1GSST9obgBglltYSbF1pjCS9SCo53LHuymvHY3dl
	xP0iGYyRB6KPp/bxydF7fIzzj/KISlg==
X-Received: by 2002:a05:600c:628c:b0:4bd:9417:6a0 with SMTP id 5b1f17b1804b1-4bd9e0cb19cmr77352695e9.20.1797589390374;
        Fri, 18 Dec 2026 02:23:10 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm278940075e9.11.2026.12.18.02.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:23:09 -0800 (PST)
Message-ID: <cbfb4a4d1fc0a243598afb8ee6717265509ed7b5.camel@amutable.com>
Subject: Re: [PATCH] ima: don't print the raw value of a kuid_t
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Mimi Zohar <zohar@linux.ibm.com>, "Serge E. Hallyn" <serge@hallyn.com>
Cc: Josef Bacik <josef@bacik.io>, Roberto Sassu <roberto.sassu@huawei.com>, 
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, Eric Snowberg
 <eric.snowberg@oracle.com>, 	linux-integrity@vger.kernel.org,
 linux-security-module@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 11:23:08 +0100
In-Reply-To: <bee2ef91348bd2a7fa081f969b805ecf19ede760.camel@linux.ibm.com>
References: <20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io>
		 <85375dc867b33a59cc40e5ea8e6b5fc74cc27b28.camel@linux.ibm.com>
		 <ayMJqQ8tNQvMmQ7x@hallyn.com>
	 <bee2ef91348bd2a7fa081f969b805ecf19ede760.camel@linux.ibm.com>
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

On Wed, 2026-12-16 at 18:56 -0500, Mimi Zohar wrote:
> On Wed, 2026-12-16 at 15:59 -0600, Serge E. Hallyn wrote:
> > On Wed, Dec 16, 2026 at 04:49:49PM -0500, Mimi Zohar wrote:
> > > Hi Josef,
> > >=20
> > > On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> > > > ima_policy_show() prints the raw values of kuid_t and kgid_t,
> > > > which only
> > > > happen to be the ids in the initial user namespace.
> > > >=20
> > > > Use from_kuid() and from_kgid() instead.=C2=A0 No functional change=
.
> > > >=20
> > > > Signed-off-by: Josef Bacik <josef@bacik.io>
> > >=20
> > > The patch looks fine, but what is the motivation for it? Reading
> > > the securityfs
> > > IMA policy file requires CAP_SYS_ADMIN in the initial user
> > > namespace, so the IDs
> > > displayed will be the same as before.
> > >=20
> > > Is there a cover letter, or a link to an LWN article, that
> > > explains the reason
> > > for the change?
> >=20
> > And again, as with
> > 20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io=C2=A0,
> > the from_kuid(&init_user_ns, kuid) is effectively the same as
> > __kuid_val(kuid),
> > just with a bit more work.
>=20
> Josef,
>=20
> As I said above, the patch looks fine. However, I don't understand
> why it's
> needed. Is it preparation for changes to kuid_t/kgid_t?=C2=A0 If so, the
> patch
> description should say so.

Dear friends,

these changes are a preparation for the changes we do on so-called
"isolated user namespaces". Hopefully, a good overview of this is a
talk of St=C3=A9phane Graber and myself at LPC 2024 [1]. Also, there is
an old demo for it [2].

Right now Josef, Christian, myself and a few other folks are trying
to shape it and send for a review early next year ;-)

[1] https://lpc.events/event/18/contributions/1804/
[2] https://github.com/mihalicyn/isolated-userns/tree/main

Kind regards,
Alex

>=20
> Mimi
