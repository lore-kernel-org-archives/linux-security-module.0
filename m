Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765833;
	b=yAdfPZUbl1f68m1mFZXgSTZQ4N/Eacp/GMcs/fsnEqI9Tx7OZRNfqb2AFlKOQAyRe1E+
	 ZHW+zWIAow1HnOaUm91Q6+82EM9LAqvT+Hxls5YfnnetJMFqbwNgH7S7WXtGviiFsMTGB
	 jEc/ZoYozdx/wntV1acBTrFwuwDhSOgefmWRn64kBhK/EPRHzq8Yw0ys4/LOWVfxRx4vw
	 6d6adV9VxZ+YwMHCDWV+K3/xS3Ff44LlwuhiweNph/SbClADLoituJRi8dOml+oKMTQVz
	 YZ/d1Q9LNgcoN2z8DE9TBNLUkHpqGZlLJ2YLfJQEBoPlWWlgxwN/V87C7CtjXklX/hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
	b=YeYJld/DYIaO14fHI4ySajw1mDFFWDRi26w/e3HtPv81J5gfN0O8bqwxDSuKHrHkOHl9
	 1FU9U1mxO76scMHtAPnaHVJyFb8E3r62a/VvbmeGZSzUL9NKTr+gkv5vpeIs22rmvp8so
	 0Q39xPhKLvB3tvbDn0i3obHw1zIGNfytaAJ4yPnBwGSCTFAZ5Q5AEwiFXFkPOl/Xrxotx
	 H+t/W13VEtLUMQ7iWCpZqmB0jIFqBmoQKOBX9va9eQOIwE0/EmTuCPRzsn2wRjqXELQi0
	 l/GXaAGbh5yPIXnZCgLLdPZfm/xeBwGsTVuUsH7ZBg6SqKDpZF4so6TrqFUticw9YVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="IyPLt/Xk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D721606A339
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D721606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IyPLt/Xk
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f3f8e00920so1476275ad.1
        for <linux-security-module@vger.kernel.org>; Tue, 08 Dec 2026 13:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765832; cv=none;
        d=google.com; s=arc-20260327;
        b=jcHo1UMgzjsuRQA74OhcwSIbyJz4d5BOQn796VfxbVg9+z0vF27IIiV7bm4TQjoWXF
         TbBk2fsLhNIvPb5G8egwR81HNCRujX+XXTYtIYXGBPUIJQfHVJMLV6iLt3jsrxcAVrng
         b4bcH5diDn2o1IQBEm9T2HYBNW3NSJwnfj8jh1raP7+TVxKH25Pq94d4+s9Y73S/S2tn
         iw6m9uhQrln/uyuXXjcn04hGgoBaHxJF5UM0JXPiD03V4zPxGIvmm6SDjiDui+sWCo+c
         srze4oS1XR9jgrqyahqUzmvNffoBtyezW/NwOwV/aC9JprrWlbT8UwVT6e3ZfTqvk8mJ
         LejQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        fh=L1LXMGgGSh2Q4XE2OyDRuGC/YwjKeo1ewz80zAreIl8=;
        b=mCOGRt/9f8xH4syA8qTXF5Y6v3Q+2eEs0PaVYlkEYNccSrcQK2/hf3s6Gw73rOFGzl
         tK4n9zZQkiFZtO/ZEL10i2uTs7MwWi57XdRofWrfgEf+DPd3GyXBYCGaV5/v6AgOIiWy
         8ey9vsfd+f64bMGNX5QA1y1GCqz6R/dpit4Q/SL6eYJKBOnNaU8+QKd3jcu9l81VJI1O
         D64WW1m9eeSU4crNwuoxvkxXCGu81R56FZ8+NgVlKoBtfYTn4hLewSYN+FMcRqEu9zep
         zWr4iKHa1p6XqNVHe4hsEDRBIBQS8q8wW6uXyZNeJN4PgLXg7+nYlKOxS9aMHXg1sQ4U
         J9fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765832; x=1797370632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=IyPLt/XkbFncc3z5CqaiXhMaoLvcXYfSaeJ+5FwLNgP1bHOMA/hSndNmNax9RYzl/t
         IvTf1x37vV5tnpfTuCHKzY7AilyS+4ymUp4pTiLmGFFOWNIzNGX8ENnio6p9f6OInsKi
         jdHGc5OJ6ShJe1+vQhB5DdQ9hiLtuKc6Ui7KEKcPMh8k4slVeNrzvobKkPr0ix9B9Y/y
         mUlyMXnnAmoe6qFrxon7a5Av4j1bCBIbNZw+5DTMbIdrDtvFeWyM3WVsxwWRJ7b2TgAX
         YvtEqkcyxhLPZtklb/TzFkYR4KJ9FZjxHk7OFFCj15dj0LsR5RARK8oOiO2OudynQADO
         BtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765832; x=1797370632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=WgHZ8w5hxdtXiLKRtC49SgHuytCSfWFw2Hbcm2bhGpA7vpcqZ5uiUNCZRlpscQchv3
         KXQinoQr/ZIx5HaYpC1Ifs1lUvZyXsa9rAnOpCu1qZA9IBebaGhI66wsS4mz2EvW+l0J
         vj8a65Q9Q5GOQaNNfTpRGt2TAReNvEbb/KCCVfHLhUEfDxfMtYuoTxbKGfvKtlyu0+LL
         Ya9NynoD3MMvtX0jkG94NaYu6Jfk2Lzv744k4Ie8iLdt8to74Nnrp1gq4o4cOgjuGn9/
         wJn4SRbHhkSNnkxUmImQzvbsjgWd/eyqJfA81I5teY3ae1C27d49Uad3XgDF73J2wLJW
         UOWw==
X-Forwarded-Encrypted: i=1; AL+hErGtT6xWJMwi1xFQ65MQt6VVIglyjpM9divWLz/hliTldf+YcCLXHSQ6MX8VfiZTAZtgk/nMzUXkF2bURYzm+ENTlBKb4oE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB+pmIc3KgwJPsHJbCxzVwCYMxmGHLkYoOLV9qAqOy9vLz3HgW
	D7hoWEZP0uyX6Amn521z9sTH20kyghlSpxgmeN9f0jiqQOjMEQq9HDvK23wAqj/6w6nbPYJJDRD
	AHB8DNFtUHPdAvLaNWmINi/6TKudFQ5KMa3OAlcpA
X-Gm-Gg: AZFdTZe4hwY+bABtfpY0DSqKvo3N5nf6+nhuBB6COfgdTIu4b0lLeWYzgpKIWztT3Xw
	W09JVXc/isOJ5NaCjktVmTu6ktzgzrII2nXY1IlZBGyWkJO5FFxD72ZTCfNcMDFQ1iqIewPd5dv
	VzVMJ1R2RczGznkPncUR9zjW+i4PN6vYZAPwaxY3ww9reG68CpTWkojE4BsY7P0dp/jYXMIcoxD
	MXm+g8bei7MR68pJMqu7vnKfSU+c9MtuL838wzMPYzqEhyf61/gIKXWGcHvtKX6uCdl2LxNtlmc
	o1fZjVYme+9wh8IH2owdSjDk9We1+d5MBPdeCj63Q1LqrqIfxxkxx2VPnn0m4UemMiqhIoUKwXP
	SDSZGFWuEH3+9LXFdOWXI0esG+A2HKJijFgrzoYsGBHK4cAEkkNC49WuCXdEpC+62mGZB
X-Received: by 2002:a17:902:f291:b0:2f3:ff8d:10fa with SMTP id
 d9443c01a7336-2f42c58b877mr3098845ad.36.1796765832386; Tue, 08 Dec 2026
 13:37:12 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com> <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
In-Reply-To: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:37:00 -0500
X-Gm-Features: Aa3M54oQWLI2kT0fA5VcihjQJeV0x059coQjZHZFc4LAXIQBXjbZ8lO2rGtbJwo
Message-ID: <CAHC9VhQYLnBMFKHxnc29sOuMXbujCHX=v4UXx3nF0nB9iiT3Yw@mail.gmail.com>
Subject: Re: [PATCH v7 11/20] digest_cache: Populate the digest cache from a
 digest list
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org, 
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com, 
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, 
	selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, 
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com, 
	linux-integrity@vger.kernel.org, pbrobinson@gmail.com, zbyszek@in.waw.pl, 
	hch@lst.de, mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com, 
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com, 
	lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net, 
	Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:01=E2=80=AFAM Roberto Sassu
<roberto.sassu@huaweicloud.com> wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
>
> Introduce digest_cache_populate() to populate the digest cache from a
> digest list. Call it from digest_cache_init() if the inode is a regular
> file.
>
> It opens the file, adds a file/digest_cache pair to the digest_cache_file=
s
> xarray, so that digest_cache_from_file() can retrieve the digest cache fr=
om
> the file, and schedules a work to read the content (with new file type
> READING_DIGEST_LIST, so that it can be mapped to a new hook in IMA; for n=
ow
> handle it in SELinux and IPE). Scheduling a work solves the problem of
> kernel_read_file() returning -EINTR.
>
> Once the work is done, this function removes the file/digest cache pair
> from the xarray, calls digest_cache_strip_modsig() to strip a module-styl=
e
> appended signature, if present, and finally calls
> digest_cache_parse_digest_list() to parse the data.
>
> digest_cache_strip_modsig() does not verify the signature, it just preven=
ts
> parsing from failing due to the unexpected data. Data verification alread=
y
> occurred during the kernel_read_file() call.
>
> The -ENOMEM, -ETXTBSY, -EBUSY, -EAGAIN, -EINTR and -ENOKEY errors are
> considered transient and cause the INVALID_CLEAR flag to be set in the
> digest cache, so that dig_owner is replaced at the next
> digest_cache_create() call. The remaining errors are considered permanent
> and cause INVALID_KEEP to be set, so that dig_owner is kept in the inode
> mark and the population is not retried.
>
> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> ---
>  fs/digest_cache/Makefile         |   2 +-
>  fs/digest_cache/internal.h       |  26 ++++++
>  fs/digest_cache/main.c           |  37 +++++++++
>  fs/digest_cache/modsig.c         |  67 ++++++++++++++++
>  fs/digest_cache/populate.c       | 131 +++++++++++++++++++++++++++++++
>  include/linux/kernel_read_file.h |   1 +
>  security/ipe/hooks.c             |   4 +
>  security/selinux/hooks.c         |   4 +-
>  8 files changed, 269 insertions(+), 3 deletions(-)
>  create mode 100644 fs/digest_cache/modsig.c
>  create mode 100644 fs/digest_cache/populate.c

...

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 3f4a6ddee322..f294a47586e9 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -4528,7 +4528,7 @@ static int selinux_kernel_read_file(struct file *fi=
le,
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
>                          "New kernel_read_file_id introduced; update SELi=
nux!");
>
>         switch (id) {
> @@ -4565,7 +4565,7 @@ static int selinux_kernel_load_data(enum kernel_loa=
d_data_id id, bool contents)
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
>                          "New kernel_load_data_id introduced; update SELi=
nux!");
>
>         switch (id) {

Instead of just bumping the BUILD_BUG_ON_MSG() test, we should add a
READING_DIGEST_LIST case to both selinux_kernel_read_file() and
selinux_kernel_load_data().  In both cases the code would be just
three lines, looking something like this:

  case READING_DIGEST_LIST:
    rc =3D selinux_kernel_load_file_file(file, SYSTEM__DIGEST_LIST);
    break;

... you would also need to add the "digest_list" permission to the
system object class, but that's a one-liner in
security/selinux/include/classmap.h:

  { "system",
    { "ipc_info", ..., "digest_list", NULL } },

--=20
paul-moore.com
