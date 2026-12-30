Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798605140;
	b=Rzh+CwegHT5frsnE9UMgtbZw1+i5z9KdV82fkZYnwEWFSlJoRf/YiC3TY7WSx1KDAfGS
	 o9PJUiYDMC7oAY2Gb2FCOC4QmIcJwQT2uaXscw17JBx+JX+AxxgEuHijz6xRcBEEqykZQ
	 SNkQNM9O/lC4puvBFJRM9PJR20poGezZrMfbieRtcvxOuVhvMwI+U9PigOESaRvmz59yC
	 hdysL3DSrq0S9XJUfM9rWsC8zcHp33oqum2eqICoFjaZ2ujbOawwnQfFItQ1RPFhqftIZ
	 16FQYDct/hobligw+6mKQ2rPdRyY14hRctn+uJK+PoeBus8UE6Arskjzr5jbdQqoFRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
	b=mNGaelX8h23vOaMKvjofm750pVGuSV1dLIVvEN5FgHFrKBf1FdooLPy1RjwxBjXu/Tpu
	 s3fDCuYZ0y0aaw8AkzPsnNeGD7Q53gyMvBwWCkpKShdJhAb8RQA/tDJQPNlCL7yXoQP8n
	 YxFKzkkdAfYF1ECbc3Scu643bwFkpaCSYuRMOsfk6x56yaJoeI3DKN7OYflnf+WaOXhdj
	 iHweM0xg+SJBkJ6azFQhjB40t1q7nnOYM/yBh427fhqmr115ueClq4p664RO7omuCOxyo
	 SvURZ4t7ThYsd4GC4T4MC2GWSuC4H10Cf3rNlUggADSYv6Fufje/eyTFhcGCf8au/5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="MS0wg/Ri";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEA2606A335
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 04:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEA2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MS0wg/Ri
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f77259413aso35842025ad.0
        for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 20:32:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798605139; cv=none;
        d=google.com; s=arc-20260327;
        b=iFlpFAmMtBa6qfEwhlWAfvF8l/IAwr3kcAwJK2gt+2YMlzTyxSHFm+28iXB9tAkGKN
         gNmJUWdJtI9e4fPjp1FOW2yfsFiDrdXWyCWVslGGz6VKw9Lks0uFgwT7S9NLT+szbYvb
         LNivsBsSol/LocyIy3/qWifZ6Pym5UfLmpagxMiBdTCPcvuYlmUKEiqqGcXHRuetEBnz
         6QsAInL4AQRGPf3d1EOeztLTUdT8+AFrerUCrEi6ORPzvGlN3kqwBVqmJu6/OC+EtJGS
         Bn/CwAZyEmIiwnsyx2nuZgNZTU6vQdLJ/YdY0r1e90dKR5ScwLeBeq6s6u0Qss+6avRo
         bsqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
        fh=xYyMu6RPaxd504lMyP1/MOXlbs047pwYV31dhRSzgsI=;
        b=T0bKzGy9LsKNEL5RlNitLyuwZO6FCh0e69q8mnYw/em66CNK68qM1xxfxND9GL1LgI
         R13oUKeh+hxJS9Pd5RL7D8tc7eQaxGOT1gQv5CMLYr7c9wKxdZBSJyhO7Lra5Lzh4ibb
         wCxhjPERKJDNsjb/dUIe0ykOctuhLFRbYTvpcslm3GmlBI3BwSGaINUcmfTZs2gUV0eN
         OjVh7fa71kbTWnfIpWrSqxsTzEm4cSA8NhJFNsSe6dTnYNfMncllhjlZKo1bkf3Zoc+H
         qI8WWnGbJSlFz7fPadnXJrBg7XzeVw9qkLHYxKik3FAJdpfeFTpIZg2AQuHsiOZNQ101
         cUiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1798605139; x=1799209939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
        b=MS0wg/RiLQsHfFinDdkHbtlWs89hxb3Nh0ENrdpfmNnIhfJHAKfWyeCbl2kUX1QcOM
         r8cflWlqCgyfoE/oymU3hSr5HnHBS0Web85ElwUrWUksJRtg/YYlomeDpEbt6JDH0sxm
         ZuIyK2dZovXjiTClHTmZLRq0QWyIU3Af/QIvTMKN5Qj54OR1+6pSlpxYN01gjAsIZGMG
         IJiNzCX2g80wdwuKq8wE5vW/iT8GvwN5Sq+fEWWZEMjqHcPrDw6tzGJ+k0Fkjh8Pyt74
         F9K2od+ynbIuX/CVSA585AN6d8/rGm2M5/+d1O174q0xK1bTmLjrb1Z5M8gSrfDCuD7u
         Beog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798605139; x=1799209939;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jxn7xpBrbcI73i2SFk+LuVCUBUojjuQOMzlSLRf/6Zw=;
        b=sUnvgLZPXITCmV9qTG/uOdOhNtUpqdMy1G8q8jQtF3RohKvgq+yp4lqNsJ6b6wYU+C
         ESzULmvDfMnekMNOlhuprxOBcUMSDoHpBDFgzNECm6lEG5MMNU7+WbSSNBNvUvqudcot
         AH42PPSE4N2E7chNX66ZqLuUtmgZH+3DXnwbGjca6QJLfWZiQ9LyTr4efSBk7knl7prn
         tdEHAU5Lz0j/z/6blwoMxlvkj9W2mVvXIOcO/uftJPBL3rdUbPDM38ybgwfl5OQmdo96
         XblauHOA3v4pCMOGRL/IjK3f0nzxtAXDd0iyYdaRQRVbmHKEA15jhaE6lz7bolV1aVr0
         KeAg==
X-Forwarded-Encrypted: i=1; AL+hErGMXd987qVBevGmxnHeehDFPfpTF0sLdzfb1rFgSqX6L07c6U58JfwMB22G7El65fozuqypJ/nB4Q5nmwrJ5J5o1T1RlFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAo9fCMsSctdN72A5U8M67dF2s6xKZbP3LZoXMLBOWUyUa7+h7
	yonC08tK0wyA6ZLYGijsbu2oUcBXyMczaeVhKow3fcacNQ1OsxYAxbN2elceUtGIm6fb3/Qwi1X
	MlA9jJFChVIzPPsMf+r/1Y6kdgMPQ5wbJvglysqhm
X-Gm-Gg: AZFdTZdB97I2qcwrdc+wIifNp88AMyxpUItgmtAV1G1tqaOiEB8bNOofH4tIddI23zi
	Gg8mJWgZnB+kMpsKh1QBGVyK9Rr6G0uyoNMtUA3zxXFRaQP+rs3JzrNqYBJSXZnKarhvDDVv/Jq
	eBDI4L+fOv5A1SklTqcMsixqMxq506pqu5c89wPNhyaNPrEWna3pfbU3NkSe5NPQQQXiM/eypfz
	jEDJm6YuTCzQ3WzPcLtmzvsYN8/XOxwBe9YFxI9G7lywb/k4YzgHXHPfUbAF3NBt3I5ZHG9W7oH
	IRBD/h8mgD8CTs53lfY7HFE5iJinjTCy/O5+YKPHiP8YDDk3L5YuEOz4R935J6l7xTQQ33WER7c
	fp4f9YEJ73EGdvg7zQ99+KStbhrPFnifUYaOoi+HT+0UwcHdWAql+2ypxD/MKp4TkJvxHwIVIKf
	FBZNxdvgBCw1DXb2ScakxSesmIU95YHLb2Ef9/ADlQ5NG4hdjJUQ==
X-Received: by 2002:a17:90b:3c41:b0:3b4:1997:3495 with SMTP id
 98e67ed59e1d1-3bbbb6bbedamr19036341a91.57.1798605138611; Tue, 29 Dec 2026
 20:32:18 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
In-Reply-To: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 29 Dec 2026 23:32:05 -0500
X-Gm-Features: Aa3M54o5rF_YZ40u2vJLW42iJq_Pnb08pGNdhc0PzIj-yMDng9qxz7PRUmn0c1g
Message-ID: <CAHC9VhRv5pAdNWCh2jk4jQozA8tWWyUW5K6ea_MEvKCRR8HMPQ@mail.gmail.com>
Subject: Re: [PATCH] ceph: don't treat every LSM as one that uses security xattrs
To: xiubo.li@clyso.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	ceph-devel@vger.kernel.org, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Zhipeng Li <qiuxinyidian@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 10:52=E2=80=AFPM Xiubo Li via B4 Relay
<devnull+xiubo.li.clyso.com@kernel.org> wrote:
>
> From: Xiubo Li <xiubo.li@clyso.com>
>
> ceph_security_xattr_wanted() and ceph_security_xattr_deadlock() take a
> set inode->i_security as "the LSM reads a security xattr of the inode in
> d_instantiate()". Only SELinux and Smack do that, but i_security is set
> as soon as any enabled LSM asks for an inode blob, and Landlock and the
> BPF LSM do so as well.
>
> With Landlock enabled and SELinux and Smack off, readdir therefore does
> not link a new inode to its dentry ("security xattr deadlock"), and the
> inode and its caps are dropped again. "ls -l" then has to look up every
> file and get its attributes from the MDS in separate requests. If another
> client has just written the files, those requests can also wait for the
> MDS journal, up to 5 seconds each on an MDS that does not flush it for
> them.
>
> Ask the LSMs with security_ismaclabel() whether the SELinux or the Smack
> label is in use. Nothing changes when one of the two is enabled.
>
> ls -lta (cold cache) of 1200 files of 4k, 3 seconds after another client
> created them. Ceph 18.2.8, SELinux and Smack off, 3 runs each, seconds:
>
>   MDS            LSMs                 without          with
>   18.2.8         landlock,apparmor    34.3 34.3 34.5   0.72 0.79 0.81
>   18.2.8 + fix   landlock,apparmor    4.2 4.5 8.4      0.62 1.45 1.53
>   18.2.8         apparmor (2 runs)    0.56 0.74        0.75 0.80
>
> "fix" is the MDS change that flushes the journal for such requests (ceph
> commit 483c915d482). With it, the number of requests drops from about
> 2530 to 1600.
>
> Number of the 300 new dentries that readdir skips, by enabled LSM:
>
>   LSMs                                without   with
>   SELinux (enforcing)                 300       300
>   Smack                               300       300
>   bpf,landlock,ipe (SELinux off)      300       0
>   bpf only                            300       0
>   landlock only                       300       0
>
> With SELinux in enforcing mode, a confined domain that may read only one
> of two file types got exactly the right 150 of 300 files, and EACCES for
> the others, with and without this patch. That was checked after readdir
> with a cold cache and after another client had changed the labels.
>
> xfstests (652 ceph and generic tests, 480 of them not run, KASAN and
> lockdep kernel) gave the same results with and without this patch, both
> with SELinux enforcing and with SELinux off. ceph/006 fails in all four
> runs. generic/030 failed once with "umount: target is busy", which also
> happens without this patch when several tests run in parallel (31 of 238
> runs without, 28 of 247 with it).
>
> Fixes: 315f24088048 ("ceph: fix security xattr deadlock")
> Reported-by: Zhipeng Li <qiuxinyidian@gmail.com>
> Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
> ---
> This was found with "ls -lta" on a directory that another client had just
> filled: more than 30 seconds for 1200 files with Landlock enabled, less
> than a second with this patch.
>
> An LSM that isn't in the tree and reads its own security xattr in
> d_instantiate() is no longer covered by the workaround for the deadlock.
> In the tree only SELinux and Smack do that.
> ---
>  fs/ceph/xattr.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/fs/ceph/xattr.c b/fs/ceph/xattr.c
> index 39634c777c4e..dc3a448eba7d 100644
> --- a/fs/ceph/xattr.c
> +++ b/fs/ceph/xattr.c
> @@ -1381,16 +1381,23 @@ static const struct xattr_handler ceph_other_xatt=
r_handler =3D {
>  };
>
>  #ifdef CONFIG_SECURITY
> +/*
> + * SELinux and Smack read the label xattr of an inode in d_instantiate()=
.
> + * A set i_security alone does not mean that: other LSMs, e.g. Landlock,
> + * attach a blob to every inode without using any security xattr.
> + */
>  bool ceph_security_xattr_wanted(struct inode *in)
>  {
> -       return in->i_security !=3D NULL;
> +       return in->i_security &&
> +              (security_ismaclabel(XATTR_SELINUX_SUFFIX) ||
> +               security_ismaclabel(XATTR_SMACK_SUFFIX));
>  }

Aside from the fact that there are other LSMs beyond SELinux and Smack
that rely on xattrs, we try very hard to abstract away individual LSM
details in the LSM framework, and I'm not sure this is a case where we
want to add an exception.  I'd much rather see us add a LSM API to ask
the framework if there are any LSMs that are enabled which use xattrs,
something like the following:

 bool security_inode_xattrs_used(void)
 {
   return (blob_sizes.lbs_xattr_count > 0);
 }

>  bool ceph_security_xattr_deadlock(struct inode *in)
>  {
>         struct ceph_inode_info *ci;
>         bool ret;
> -       if (!in->i_security)
> +       if (!ceph_security_xattr_wanted(in))
>                 return false;
>         ci =3D ceph_inode(in);
>         spin_lock(&ci->i_ceph_lock);
>
> ---

--=20
paul-moore.com
