Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798648041;
	b=ApWI/oTIs82oo/TRG2leZYRNFLNELRlBs/oOu/xrLXzD7Kw3tkRj1bCWw/SZBHhTB52r
	 ZXevfo8JaCXfxFpQhSzM0a6YkQsyP9TF5EKeW9kIZFGOG6c+na0QZS8pguJgGdaxJuLBa
	 adnt58/csSzty155zANQsIzyeKMUuiecSRGvhHT87+oQI9fi9paCbXbdIAphNNBNX+XuY
	 4KdkGLtFvjWneUq/tzj5Ts0l+Ob6k7vWCo0UKanKuH1T6tnux76V/gTxqK0AJrgrMvyyb
	 ED3zL9CsY6opn5NFj4swRiT61icsHQdZVoI9/JttXqvwra7HmNqFVv/SPf7H2Y+m5Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
	b=lU0VYQ365enzTRNShZ+0MBeWEQTsMvKAzsbkYPcjS65ifP2m3run3lbyxY7rMRLkiqz8
	 6NuM5WZypTxbqjVHLWq9r4sgor7WeOOH5ByehamOlN5L/W9TkzU/TtrPHIT4brwVc8RXh
	 wItrTveVWYqTw0GIqFCSzxourLYOP24v8j9XKLblpBGG8/QduohCEglVLTqs6bYqMPTp/
	 GzCOUjy4IVkUFCQ32xXf3eGTY3NijdEYmIZjlmuzLA/2R0iWU4kD5r4dl7hBEyuBXG3t+
	 rZNGf8kC0qmJm7xcMjCvixK7ErlespP2enMXQRksMZMA8tgN3V134OLMKW4aOo8ERpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=EuRGfOSe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492CE606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 16:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 492CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=EuRGfOSe
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so3079953a12.0
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 08:27:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648040; cv=none;
        d=google.com; s=arc-20260327;
        b=A/BnbJc0RMc87ixdq8FlicfU923JUOZCB3HX179B/tWynce9bR2I0IveAwRxFt8Mvx
         M5DJKQEFWwFiqdsUwccenpMjRfpy6+gb6YoCoCDwO7r+pUGaxDxQNlCi9cqja54erOAH
         L4UsjLdKS2zQpDv6d6vRZ0oUjj9HNtoHPM/BFhUZ14g0mNZEPyyoew7fi/98whxNnyPz
         vVto9BBNDZoJla4RYJ6cm88Aj6iYRoPpkOTYWXAM5Urc4dek2q6Df0+ktOMnDZmHOs3a
         nN7uB65SMughhAiDrVVm5h4ij73GQSnMhg4sIKZTs8ZJlnDJeLY9SoZTjxgh5lNeBrys
         NzlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        fh=w3bWr3SoGkGJNIiztiyJQfzK40sS1IRyF4BSXgmp4EM=;
        b=FyukeflKEFdFp9S1N2/O4cXzBvarGpEDa8xyQc9JHdw3rmFl+H8m/WM7zikUtG4WQI
         Y1TDMxawaNf7r1V7hGK2xri9ng6R6EffpPehSgZRoKZf/Lp2hkYxnlQKUV3ZONOBYgV2
         F/FDEkEl3ynmtq3JpKd5W/+1Jm5nEG6p9eyFl5MNU/hLNdf8QErj3RucRagkACQl914r
         doahXmno7nVnoIOUSs3w/kd8KzHrqA9Nw3uv+5WrthquRm0p+KOJSoAjhlhQHHkQ8yGY
         gBW+KYiRbnehRe7NJntCk7UAvwXZa4I0qtGS/G2Xo4PrRVaebRIg/DCfE/wmsdG8nfjV
         2smA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1798648039; x=1799252839; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        b=EuRGfOSe1K0NwxSqUhop33LOLhmhT+RMUX7AkQc6+HZe94My+01s6NHFOWsJqnKoy7
         yOkbUiLpAWL6pEGbRKU2L7skDiTgBX2Mghxs2Uq8YFqk+859aZlxENQtzDz5CavXV0X8
         q9XU58J491JSfLhsc7B+DNi1Xb5pNsQGpvWBKl9DtnJECb5VpccJ4OchZQXtlRwkryzw
         qIrfJatuHO6JaPUksQ+HksZHZpikstZb7xfYTVMYJVOUrXFVZij98kwD6LpedCd9zAKv
         vIDVdxTsvPA02JzWvBLZWFEr0pfscHZNiGi9Vvtt+CzyG8GN8JhGDGdY4EUQazk8nkbB
         EnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648040; x=1799252840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        b=u3KMZfVezU2E9i8qqLW5tZcdJj7uELsuZXjdRCgrNsf1e97tzq7QZZt3nUbu+y1zWU
         XQUdqdVTGW/2CxVLPuQZN54/BzdMMXy9vxSZwEu41KDJMXXx2TUDoHSymG2jriuLMKlI
         dIft6TLffZ1dcKNRKOIkGfut6MfaW1ZFU+TnQRdsceQ5BGlPifrdjta/UjCDog1BtHNs
         D5uz5Suz5IqjbRTO+dw4QIit0rq1kiOHK73CajqIHIutErYf9HAr7MRgf7nfUJ16e/PH
         0aKdbalSBl/55rnOkEg7wQ6iG6s/SYNALsJ0j9y2p8QSdbUBCP+7/ondybIxdXzJ9HC0
         x+cA==
X-Forwarded-Encrypted: i=1; AL+hErEltPfrrY+gNOumRwajYB0pxdDIeC0iWihd52Lma9kxPFUM8vfu3cp4BMY0afHV4m3mA96PJgAXHlmaXwhH1OEn1N57yRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa7Ft7v8oWKmZYTsIyG8K64+4bwtXMS3aeeKVUI+gh2DQ1OOR1
	u9eUsx18gpl/XxIAgOrBmKs3oLKkocRmu2/HDrw0KGtV3H+9dyicdGvcmC0yjv4mOGL6TTokBqI
	MOCSnhnYm58SizbWtYtnIH2aqUWsHrlooNI4t/V5Z
X-Gm-Gg: AZFdTZfHRaxWEFAK7hlRSqAcG7NWV2uuPXTD3jsgMm/zJLdrKMoQixACsbF8nbg0Wb5
	rQd3XgDfsHK+SeK9b+GFDBAIrNtoMkFbFK8EOexhE8ldqeWdkqS/+3iOQnI1Fb86A8eLZy4LB3l
	UARKvacBfmhvWDPWfrp9aPoxxbnChxhyuJY9LtQwmErm37Xmrte4kZKsl8aMY5P89B51bNKk7sR
	0D8w1ym/eSRrZqp/TP5OSSiXRsmHNBGuRrlic+9DwmJSIaqTlFfnOnOZ3ZLE5s/54MJBno3jCmB
	ocUcHCNSSNsC7tY//eIeHqfL0K3BHwxAJpRVPx6zQSoeMlyapKp368SAizy2wnEJ2s95d0zUVqg
	yilZJjSs4ie7pf6nDsVbZa38l/C28a65UfEe3LWtlRjDekC+Jf/8RxESfR7YW0XNBUYiCeRA3Tz
	lTt7v8mUCK9jUMQo9ylf9gJIXLV17SrBsbP1iA4jLXh13d9dKjIg==
X-Received: by 2002:a17:90b:5606:b0:3bc:1581:1bb5 with SMTP id
 98e67ed59e1d1-3bc15811df6mr15802720a91.65.1798648039383; Wed, 30 Dec 2026
 08:27:19 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230130025.11225-1-danishkhateeb03@gmail.com>
In-Reply-To: <20261230130025.11225-1-danishkhateeb03@gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 30 Dec 2026 11:27:06 -0500
X-Gm-Features: Aa3M54rzIp6knKYFRN3y5fIydQ_hh8005yCnkUNj0QzduPqTVJbu-L_UGqxA5-8
Message-ID: <CAHC9VhRq0Q3xXzY0ov+d4tZf=PBkR25rGPNJMF=DzraPWec0Ow@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] selinux: don't check setfcap when creating a
 nested user namespace
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, 
	John Johansen <john.johansen@canonical.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Christian Brauner <brauner@kernel.org>, Serge Hallyn <serge@hallyn.com>, 
	Bradley Morgan <bradley.morgan@linux.dev>, "Dr. David Alan Gilbert" <linux@treblig.org>, 
	Adam Williamson <adamwill@fedoraproject.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 8:00=E2=80=AFAM Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
>
> Since commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP
> snapshot for mapping uid 0"), creating a user namespace asks the LSMs for
> CAP_SETFCAP, and if they deny it, the namespace can't map uid 0.

Looking at this quickly I don't really like the special casing with
CAP_OPT_USERNS_CREATE in the SELinux code.  (Re)reading commit
2397c70f7645 and the motivation in the description, I think the best
option now is to revert 2397c70f7645 and find a different way to
handle this.

> Existing policies never had to allow that.  In Fedora, xdm_t can create
> user namespaces and has cap_userns { sys_admin }, but not setfcap, so
> bubblewrap fails there:
>
>   bwrap: setting up uid map: Operation not permitted
>
> "bwrap --dev" maps the user to uid 0 in one namespace, and then maps that
> uid 0 back to the user in a second one.  It has all capabilities in the
> first one, so this used to work.  GTK loads images in such a sandbox, so
> lightdm-gtk-greeter aborts and there is no login screen.  The check isn't
> audited, so nothing is logged either.
>
> Only skip it if the parent isn't the initial user namespace, so that root
> without setfcap still can't map uid 0.
>
> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for =
mapping uid 0")
> Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
> Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
>
> Notes:
>     v2:
>     - Only skip the check if the parent isn't init_user_ns. With v1, root=
 in a
>       domain without setfcap could map uid 0 again, like before 2397c70f7=
645.
>       Found by Sashiko.
>     - I didn't add the Reviewed-by tags for v1, because the check has cha=
nged.
>
>     v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb0=
3@gmail.com/
>
>     Serge: I kept CAP_OPT_USERNS_CREATE, because SELinux needs it to tell=
 this
>     check from a normal CAP_SETFCAP one. If you'd rather do it another wa=
y, I
>     can change it.
>
>     Reverting 2397c70f7645 would fix this too, but then a task that Landl=
ock
>     denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this seri=
es
>     that is still refused.
>
>     2397c70f7645 is marked for stable. If it gets backported, it needs th=
is
>     series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
>
>     Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
>     a79543c10b20, with KASAN and lockdep:
>
>                                       before    v1      v2
>       lightdm login screen            missing   shown   shown
>       in xdm_t, as user lightdm:
>         bwrap --unshare-all --dev     EPERM     ok      ok
>         unshare -r unshare -r         EPERM     ok      ok
>       in xdm_t, as root:
>         unshare -r                    EPERM     ok      EPERM
>
>     The namespaces setfcap_test selftest passes, and the results of Landl=
ock's
>     cap_test are the same before and after.
>
>     An LLM was used to help with this patch.
>
>  security/selinux/hooks.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 54bec0ff7680..1b105d705fbc 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const =
struct cred *old,
>  static int selinux_capable(const struct cred *cred, struct user_namespac=
e *ns,
>                            int cap, unsigned int opts)
>  {
> +       /* Policies that allow creating user namespaces may lack setfcap.=
 */
> +       if ((opts & CAP_OPT_USERNS_CREATE) && ns !=3D &init_user_ns)
> +               return 0;
> +
>         return cred_has_capability(cred, cap, opts, ns =3D=3D &init_user_=
ns);
>  }

--=20
paul-moore.com
