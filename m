Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310329;
	b=Atb2sTCCEpdi/rPfPFlCSQjvq5EFxfgjk+9jMkCBthWJyn3ww5FVUrgAtbCYlWlWCHX+
	 yVQePo+DoEcJsoos0Qeg44nKqY38z2WRoYtTT4QGRdJmris/wkDFx4fMlVxVsePAqOq8m
	 XJtdS6k2JiySOAdMEdNx+wCRlHP/2kJB3pz6CPZLsbMC9g/FJlyyrfgdbpyyVb8S5cLXr
	 y+KrlSmMMznDiDif23QbZ3jqvFKpuC9pK0TC96XoEuWkFYRlaoresG4dnWeHpqKluGN2w
	 MleB2K20hvbtEfCfJrMIl+PLDkFmkWNQPmf4d0zQzDw04i4aqhoqfNgZIAyyz4i1n/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
	b=hxIIMs0FEZxnlG1a7oHyTMWz5La+Oqxofg3F8AkTYtwkAASOqJ/oKSi6jNfui6vmb3rz
	 E72TrCTb9V1EgNeYwZPy/2gOsdFDxlUfDjeKgBXofgNhQtYWRmvUWDV7cTLt0v3pwBv3e
	 km4Gbg9RBr5IOe3tT6CGiTBWp0PxKNQJWpKxPlmQzkFUWHnmdOE1tLVXZAMNaLBZDzC7d
	 gsn8vh/tZKUpCLeKFuDJGz2EFkNve9gOYSbC9cFx30bca2ZLKdArLArfvbp5Gln9eJnvn
	 3QCiP+zeFeg9Wz23Ytpv5UHPiKTigEeydfEXNyLhpXzb2I+Dy/YVjnvcyOlo8kx6vEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYiXuTGq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ED3606A32D
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 15:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62ED3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYiXuTGq
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c515369b627so1670149266b.1
        for <linux-security-module@vger.kernel.org>; Thu, 03 Dec 2026 07:05:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310328; cv=none;
        d=google.com; s=arc-20260327;
        b=p17WsbptftX765bjShWEVTDUszHPCMUPtOaeAJgMUWyDulxkG2tXuLv7AEJnqdubca
         AdUJ7uhg0i35saDlRQ0XZBls1alNrjjTEYjohWlBxeKYJkhg42D9p+WhwdDJ2JyMOFEK
         6h2BCa4JoGhVCYVN6Mt54wTZhdwfg6aZq15OuDYwwXRoXeRDQLM5co8NnSVhXD2wJcyt
         1YfbUkGLwqBK3SvFFGd+WBgyud+XVNufFNzy36UeivyGMYrNV/OrejlVSY8SiwAES7JZ
         OsQxMcw63rbzPYy6rAG4VYK6UMWF0BiDY3q4O7AJWuMwKRXZNlDptkdCsQWIzc84Xmmb
         Y0RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
        fh=pWB8arVu1ogLIzLhwwlXJyuOKeKaRn6oVH+i6jNpd7s=;
        b=didUXdeMPNzlF/83N1qTeVT4oslY2/MYqi+Z8dj8Ja29Wo8x2K1cFsPxuag1pdPXWG
         gPnfhAzpaIPZiwy8/yGt/Ew569ePLSu0BODqQGxKIrxB8sWtPDpaR7CsmHMl966K9eSU
         /Xm7vJ+ap7J6PSEmCoXa8pFwkHKcb7rP9+4Vj/c2p6VkzOl1PdN87Cn4bN2XLkOKJMZq
         pTnjfosA/jrrkj0hw9uroDPU16U2/02tIMS+xB2+7IUIqWRQgkWxNfAksPWvAe0+wm61
         ALaGe9bQx94Xf5JCkGU9fVZvO70CFhxUCwnv0xmi90v5CUtFtNbzWopF5+wlx5MfUv3x
         P6dQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310328; x=1796915128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
        b=lYiXuTGq59SkBGFQouG+ChzmhYdY2hG/olV1Ykx2546nsBCMGYQ0O+kwKNAEFHsGBb
         meOIC24gvZPV35rpiZLvggyRE5MHBHtXGFLck8eAfPJqU+1FgKYlWSqRXcZv1MZ475qk
         0nTq33j4ESCL2jDuOxBkNAdhMOjZMlogfMJDR5HHwWqtOqUqMRwLzCgtrJX+0rouLVMi
         u50jTBhDYpRbA0PpJuPjuoNqCy6Z/j6DHaEPoUDWeeEyoSPSuLZFyCYLDn9x8K9b1IAl
         Dc2XSB2z2De3V2ogVo1o5pFIhYFvDr2VGw/6J4pA5N5lQxCAjf6/31/pXUnnvUJfFQoA
         Ilkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310328; x=1796915128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
        b=STR78atnhO/IpPGzU+3kCsTwLAxTUC6/VaV2In3EFs62oATq64wQB50TAsuTRgnSYn
         /thndTWgHQvlA8k/ur9lQDxuHjSanrWNTjfN0xl9w3Cn/lmhvOLCoSwIWD7AJPx0+zbR
         Chql/t/2c+TxX24yz9RdA05zJo6r4Sencb130LFfuaSK6iBlRM95ibzYL5HspBCnse59
         L6jKx/iuoKjn7sHEP/Joqn8rK0+/U2k0Oc2Zd/Co582CGtotlyPCiLzBmeXSiTGnkXd0
         shnHuKGBFG3/N/aR6c/xTNMmrik6d3ASsF9HHpJ+79Gv0NlszUhqaFnftPgy3nzb3Q4e
         hDFQ==
X-Forwarded-Encrypted: i=1; AL+hErEGZIiQnMFj/JDeb5tEEQTIUZAh9+UvnkjgNtJDNn4Rn2z997Sbgs9ofgs/ILOQlUnn+GbsUOR5MHAWzMVjbp6LLDTou1M=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+5BI5//bk3FMXQ3mvGfOAuvNiyE+PSxw+VzWPvQrD+zj8aFJD
	Vs5z1qyvJAUpepmN8qkVCtuxSveKToBfCt8pso8+LiCfpBdtIGDp1mzZh591cfapSNrC8k6jb8n
	gnZvKZT0Rnma3QmHlwbKd2w69HiYdE7M=
X-Gm-Gg: AZFdTZcT94f6gwKYeyVE36lR9up9aXvdz3tRCThWblzz4QsgVYEvFES/J/Nn4SlGtWq
	ccNJKNOvsXWZGmhROox+v1v8uL382/nYhv0safhPhZ3bJSJKxF9lo8vAckunR9lnAYHq8lYv68Y
	Wq6FbFCBv4pZcxKUHYFrvgTwUrOb9AaUTfnaV/65wnffL+tDyOWSO52slYOG6EU9n11CReEcf6k
	OhsFFFy3oQOlW/+WSmAWMCjQc8WJXfnHJgmeMCgKuBjhP01AiKRbHADEmFZTEgVUprLMLkQEu/d
	btevILti3Tcr3OtMV+2/C9XhzxdO7NXGWh8ihb1d2Bt+pxRwctepCywGDibDJjru3PSJ+G9HuzC
	wuDduYKPl57/mpi22xbgzuPl2nHSVPGjbiIGTv8Zu0e7F7i9kWcVCrbnA6SRgJpB1mMDWnA==
X-Received: by 2002:a17:906:1103:b0:c41:1e13:4ba9 with SMTP id
 a640c23a62f3a-c513a52dc83mr2626962366b.6.1796310327468; Thu, 03 Dec 2026
 07:05:27 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 16:05:15 +0100
X-Gm-Features: Aa3M54qAMSgJDd6JCBOKrccdwximbfS-t-THwwJ1d0sxpzr_echVwAtlfyrUdn4
Message-ID: <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com>
Subject: Re: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Vivek Goyal <vgoyal@redhat.com>, linux-unionfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:31=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> The security_inode_copy_up() function calls the inode_copy_up hook of
> every LSM in turn and stops at the first error. SELinux and Smack
> allocate new credentials with prepare_creds() and return them in
> *new. If an LSM which runs after them fails the hook, for example a
> BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
> returns the error and the credentials leak. Nobody puts them: the
> cleanup of the copy_up_creds class skips error pointers.
>
> Put the credentials before returning the error. put_cred() accepts
> NULL, so this is also right when no LSM allocated them.
>
> Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hook =
for unioned files")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
>  fs/overlayfs/copy_up.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> index c147ad155b79..6195e5d47174 100644
> --- a/fs/overlayfs/copy_up.c
> +++ b/fs/overlayfs/copy_up.c
> @@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_creds(=
struct dentry *dentry)
>         int err;
>
>         err =3D security_inode_copy_up(dentry, &copy_up_cred);
> -       if (err < 0)
> +       if (err < 0) {
> +               put_cred(copy_up_cred);
>                 return ERR_PTR(err);
> +       }
>
>         if (!copy_up_cred)
>                 return NULL;
>
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb

Hi Anton,

A fix is already staged, by the LSM maintainer:

https://lore.kernel.org/linux-fsdevel/7695c09e696343176f9d1e1c3a3f4105@paul=
-moore.com/

Thanks,
Amir.
