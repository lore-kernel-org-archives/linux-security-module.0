Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867223;
	b=nqIMDUwkVlL4JM9a9P1HOFLon9YC3gbf2kHRjCsLVLWQoOkmpy971QbjoPHWKvMeOV2W
	 7i5HkOrLrmeWNzfIiF1QCaMGo3tAorBwb0QjEpvJyF0JWXJXbfldxj7A5g+G7w7MBpHq9
	 1qWQo94F+Kx4vCQDi3ho/h/w8Ax6kR80JP6NYqJVP64myE7SBejiHldGQOhN7fgZk0aKL
	 R9ylfZnzhFvd1hzYoXoeKB6RPrSGXmV/VmAKcDnMLUpHODM1rDmgTUtCjs70tx/KCio3I
	 PbEqTJZAiemYCwQ22VdKMo4UTOmxC81TliqnWwn+iBu1qCrzGwFivGASOoQHbn+2BGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
	b=n6sq6HKo0XomJJcJwcjkMV1D6UqNUvJjVTVOpTjEAnUpbe6lML3DsTWv6aunmUwNZ9wy
	 uJjVXqRa85tbSH2vL0oFtQ7hmdaQf0qyhouRYxUqDG3rSzPMClQ17OkLdJMmZ2drGS09i
	 MngDh1EArm5OO1cpK2AkXjOivjXHpLBsnM6VA+ZnRrVihJXcgPUcNf1gXXDCD9cTSVGqK
	 gn/V6nZh0jvcbBz3Z4B0RRa4D4flaos7+tO92wiNDjmRnAtr7vMDFjBmPBJPk4/eoPM3N
	 1Crqx/jQkZeW1M6vh0ZsQWcDNbrKgwPZ2EWCOPXRKe85EijJrf5JkqAfev334l1B3ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="Av9/q82K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A35606A325
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 01:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A35606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Av9/q82K
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce174c97d2cso53687a12.1
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 17:47:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867221; cv=none;
        d=google.com; s=arc-20260327;
        b=CTKK3e5zwjdHefbCVLjCTawS+UNNjdahYLtvJYKW4zEtktzbnXQ3iSvlTJhWgfbEMd
         +mwzoARP/nZLwRaCbUL63O1Buw1At054hn86YSt2Qe4HyGMDbCLDzF213VfqPQov5w02
         V0E4ntTC66YLccTd1H5K0Z1IsuIHCSYmSu5HhLYIJJJXfGzjIaWWgQKnkCJXd2MJ6ZMT
         YqNlzX6B6a02e2pBUk8hSGHUaZLB9p0Tr713uaQcnNaY+aXhHgSb9sOETwp3R+Xxrq+8
         dzHQ03Dnakj1LtNgYwXAidNt5kA4amTCCS5ZkZ/Q7qSDkpj/9STmSSlw8Apo/+rKiRSM
         rSoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        fh=vJ/6L8iCN2B4cvxNJeBe/bS5LpdIX/r8R2ry4nyybrE=;
        b=BqMhmnjLQeKLCn+rHe8TBk53+DdsAY0uXcs5YJIIXTybdgp7GzUic7FV5QcIf4jZUr
         VoD1npGrOXF1Ctr5qDSVsMPjo870WSalLd0Cf2f13AAc6n0PoDcXRC8kd6RDrvd4B0/N
         sr+qOiPjrAak0LEC2eWIEdGPMw4OKPOSc98/f6AOoPRXtRQI8zwK9lt+3m9xIXe5u5Xg
         aXy1NqXWrYItZXxuzFwHaMn25AJCmtFBsS0OADzHJgA5NJg0bbtYU+S6q3MGi5VoBNCh
         bOFNgGXEYsFvTRYAtlIw2kFo21O2ye1pKwPIvekUeTHy7OB7whpF5FDXTBoCKdN/2jeD
         QmPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796867221; x=1797472021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        b=Av9/q82KaSpOiVMfR9CBKl9dWBSMyDxbco5irQ40VflrmAdsRI+CwWFe8pktp5vhoe
         odVn3bLPde03RIzOgVNW5zmMMECAN7bZXM5XWH97lfaZ1exkKi0n6/gCNbfkAnWuvLMc
         0+1sdntxPycBV5YW9T5iizV/0yNqBiJR1lN0guI8Q/Y7Muas2vUGQQBius7c2YUfhqoI
         L6CVrq1AQu6dr7BFrEawK1uCHpm95KPKAu5Uf1dXkEOBjZwzbZLmQPyr41bM2PDx/2fM
         JFTc+bQ6BYv4OwKIERdNrF2awhfC5Y/FjQsHp9if4tXxSxF4brPGhyfPzILVeLSWJ2XP
         huoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867221; x=1797472021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/75kLI1jHSMXZBbHp+Wb2+8MrD6Hu+hopj+n7dxBrI=;
        b=QLNEDSmBawRmEZSs8bXVociGHAd4FXdE6WUfmGmuxAozS5hEFH5HcMORy//lLeFzB4
         xYz61L7v8uTyI8tai3IP7RDkkEPZlt5MQMvY5uVWXsKA4Oadl7G7pFBzb3LiKP2m6Rq9
         KqaFIK4Cg3s+tWJAIznWru9/jB6GmxPhfn2x9s11MCTP0cF1eydlQK11B3D8lkHTsV4K
         Rylti52YOICbWXmextGqHMTu6lWCdFbxvEf72k8es5v6VoKhHmlcDdvgbO7l+V2I8YcV
         x1Ra+2n0RNku+PwRAohWnPmXSH/sZXinuHyngg7UuxqKj9fsnwM5TMGNQNMNCVf905Zw
         Lw5w==
X-Forwarded-Encrypted: i=1; AL+hErHKQ3QglSpIixOgh84poGC7iaoST/mtIFOM8SPCtn8EslNJNmJLUoLLis2dt2HfiIshWwqjg9uDqhIphDcfzQyFpmyLKmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BQeguZ+wIoUcC3Pgp+A2YyNZGMw3joOKzGKkL3RKxMOjdrkC1
	pq+yNJtJY1zPjAakIxgkoEw9eureZr8kwjzus766YNNkKknve0HytqgToRwgCjULuYaOb0fiQcg
	6oR6oW9A9gUo76C+9YZyzsPRMzBLzkpuN6jMyA/Mh
X-Gm-Gg: AZFdTZdtvWGpHVaW8STwjgcCnSvO/n3M6UvCINddkTXTMt9l5kcnwBeWlcQ82areaN6
	bsVs5OyAZAq7NWJWjfGSn4HTbswSJ8NpuFTUYbnUTLN52LI5qlpjlecMTO8pGN/wAhmP7clzT0o
	9g64Abgafqut2XOYtNFrnpGACgsivoxfo6Wm5h/bMKcAgbdxYPEhZ2IBGTMBdbkq2AZUfC/91z1
	3ZC2rdWajjgJCazHHdSU+jNZuiuW52OxK4XgfmyJq4m/0U/y9sVrA3hbQkCQQyKn7o3WbuiLsqp
	tczj0tB/1m7Ep8U8jH7+jJd2QPmkCivgCoTDzUXKW3GlaLf+nYpsrPqpLU+X0dBLsY/G2i4vYmq
	29gce3ZZvvLyjkmCwq2OUAdrnMWXkYPbLAdvnxjwQGURd5+01aIjAYwzsIQ96WkiCZjTa
X-Received: by 2002:a05:6a21:468a:b0:3eb:3b69:77b1 with SMTP id
 adf61e73a8af0-41c5bdd1f68mr4760777637.46.1796867221338; Wed, 09 Dec 2026
 17:47:01 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-5-caixinchen1@huawei.com> <CAHC9VhQR3gkf5H7hc2uG+nGHCvJVoDg1vQyv6G2SDx1_usAVdg@mail.gmail.com>
 <e00e996a-1372-44ec-849f-990f24a71727@huawei.com>
In-Reply-To: <e00e996a-1372-44ec-849f-990f24a71727@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 20:46:49 -0500
X-Gm-Features: Aa3M54pimV-qnuzWW_jEPxJstX60aF5SK3PDvs2mpid57rKZCgYGvgicGfp1-BY
Message-ID: <CAHC9VhSa+eK1GVRsm=AdJd_UbJyWgmakSo-wOONyGJJ8BEgHXQ@mail.gmail.com>
Subject: Re: [PATCH v5 4/8] lsm: remove unused lockdown audit data
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:34=E2=80=AFPM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> Take this via the LSM tree, thanks you.

Merged into lsm/dev, thanks!

> On 12/10/2026 4:19 AM, Paul Moore wrote:
> > On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.=
com> wrote:
> >> Commit f5d0e5e9d72d ("selinux: remove the SELinux lockdown
> >> implementation") removed the only producer of LSM_AUDIT_DATA_LOCKDOWN.
> >> The type, the u.reason union member and the audit formatting case are =
now
> >> dead, so drop them.
> >>
> >> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> >> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> >> ---
> >>   include/linux/lsm_audit.h | 2 --
> >>   security/lsm_audit.c      | 4 ----
> >>   2 files changed, 6 deletions(-)
> > This looks fine to me, and we can probably merge this regardless of
> > the other patches in the patchset, would you like me to take this via
> > the LSM tree now, or would you prefer to take it via the Lockdown
> > tree?
> >
> > Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
