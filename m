Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621900;
	b=B+jpgRomnYiD3lZO4I1KhgV5hWOrhuB2T0PIM9y3SWfafDHJqRPyb4dckYSoP/DOayzi
	 kvkzTG2d2pqryPk4sJNnZouhwOnnNhXgSRKyRdOfY07xlK8NjaN8+puJ5vCZHuZutS1Dr
	 rLb/Hjk+T+nBTV0cVG38EsPIEEsQNuTMDTQ/RQcWULmPZ3gCG/UjXLpceTlvmA4ub+YsR
	 qAjo2jzaIPYxlhX1c7MtU6hb3tQPPVTj/iJHC3vpZIYYCLqAFi6hINIKxwsMbfvZl4Axj
	 kTBEhRWaSBqO2AqELD2ZfkUgQ5T1P8GGSuYx6z4t9/5HWDjAHKkAUmdWHLPk9HrGeZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RHvPkeNb33w9QC4tCuUsHyLVmmkkUCG7ESK2fwnpMmw=;
	b=MYNjydpYMmjWenMCaxxuQkrcmJf+3kh+isc78wKW/7N0D1eRRdOYaEk2Wl+eKI45qxGT
	 S4AqILbJfL2XOt5W6yvw9pNUy+UzxeDkfOu0jVSDrKAeMJ8bGa/Wg+pIJNBwduLPzxhna
	 afFlFTdfLc1dfvHdeGQqg3ubNSTybJwmKCBMxxvKwa8Hclkx5W4bGRoaSn4nkVTlldAj1
	 GpJwMRvS1qX8sSTcsbb1keOHOqMr5+GgjopFCEn9kAHcQHdQFFwLQQUUyQohbr+2EpJIs
	 r2+C74fVb63rDdY/iZuW8hey3a2S3XcODFXpSAlQTEYMND6SicgHXuOKCLPU/754ZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MNmzh1wC;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7B9606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 09:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA7B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MNmzh1wC
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so45811215e9.3
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 01:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798621898; x=1799226698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RHvPkeNb33w9QC4tCuUsHyLVmmkkUCG7ESK2fwnpMmw=;
        b=MNmzh1wCfOV2mXFUeyzPhCc9LEQqQLdYrdr4M1darhw8LPEHKvhtgbtQCrsbukWKQE
         3MeKmOpikIVAGZItHU8y66DlHeTYuryhNemnKVAGlMOD4AS4v3Yg92aMeUP6KiJDh76o
         135/a6IarF2T7BNHE0T5YM34qjM32suIx6GGis6mHBJX9/mUOF8U0cxXzY2xbOit4onu
         4k7OFXMmtDRcxWxAQL3zg4b6VvrfyodlUZa9hwqestYrJjLzikzT70UeUU6Jhxban4U4
         8VdbUqj/lU+bz+f0GLoeipHxcb01qEkIBbsYKAzg+f4iNj41ep+eYmgnNTkd6ScXtqw1
         Owag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621898; x=1799226698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHvPkeNb33w9QC4tCuUsHyLVmmkkUCG7ESK2fwnpMmw=;
        b=0sLveB/gAV3zywkHdB3g+rJ5pw1HI0SxIK9Bd3Ica7kQ8TAbctbZT+8f0qLllfIR9n
         MO/v9ery7xQMi1Yb8R/aa3W3LvArVDagJiQTG4ZfZhFzmj7K0ldiDSUMfhCEN5+6TTLS
         MSazGrh6uiTCUy+iUPwhKDfEQcgKQBHkFwEn5FfCggOJqy/z6ds4XJ6Q1b26wAB6iG68
         /twQJPVVaFXNR0FsMZDu4CnAKfiIoagAzlySrD+VpPapox0fbgk86dGZeZGPq0tpPuaq
         Ay/yYLiPlBavBRXr67z9FhRuFnl+ljTcksq3rRngysNmXkvEhDHI3hM/WRgd+KL7ZbtJ
         +4eg==
X-Forwarded-Encrypted: i=1; AL+hErFgAnDycHwWAGq2/tyMqGbw6sHGu2s3OgNqVaO+frPbU9CYDqWlxfZj3XMQvVsSFogeBbnX4cpGCy7F6wwbYcOIie8mX1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS7gIJPcxV0ZhEXIs3MAepcIO47R8itt9hFF4c5f0avkXVZpNf
	vjG5np0cjxZcBXNJo0exZlAwbgMovtJuxBujNTIARX5ecAP+XRUI0vAIDHkr50Adw0s=
X-Gm-Gg: AZFdTZdc3vMJ5dh6DmzM7vowKdTTsYEEFfFziaMNlcPrWsCVA7+nkm7z9QPk0AG+Wx4
	MzxCRRA/8o0rGa9cBZXxk5bHr1f2xk5yfeJWdKPoicMIql4LNqRwanhue893+kF8eAmtWCxVzZu
	2fEDK4GYeLLhnqu56V5tmGSpDZwXKtiLUbaaztt2db1bz6AOX/tTFWpgpLCKeOHnYDK5j6+wAQ/
	ObDvMKdzvmFdioO1TSXdwzRR7anVjgDBRP6xgrGg3TN95cjQhroi1iIj2MOTxGROhfd73h0vlq0
	R/fI6jGwkD/KZkn30IBhrfPxX6/Uxr4EHJ/R4rZgsiy5QM51+RsNRi01008rvCcMTaA4v58kGHo
	b1zMusZBLCsttzRUEnY3wkmQdyDEtUZYdxAisaHzjX+0FbaVH3h8qwu1pJ53D0iT+YgDxzy3xM5
	tEjJP1Siw8ieLtGAfVIUiCXQzbpfeMDb0SeUefwzDYPn0lcMvX7zPPIMez6zT0FrB5LWjV5ykEZ
	qYuqcItM3Gyvy4OHgD4mTm+y4XSxrfNvFzviHaeheq8YN9wFapIptjoiIIfGFIKErH++KRTG3A6
	oTS6T6898YZMKLCWBLWoyaYKfT7jiJgVbeBUEM9mYTEqNuKZWd+vsWITt8ojBnTc7aZ7tdtdnxJ
	C55XbACbjHIICF9F6Aa4CO2HpGqOJ3hNwfkIwFPHaM0UganElqt+L
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id 5b1f17b1804b1-4bdcf85bb9bmr350524315e9.4.1798621897882;
        Wed, 30 Dec 2026 01:11:37 -0800 (PST)
Received: from [192.168.1.5] ([223.64.40.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm36162127a91.6.2026.12.30.01.11.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:11:36 -0800 (PST)
Message-ID: <62f4ec6a-af36-4b75-9080-cdd102f97b65@clyso.com>
Date: Wed, 30 Dec 2026 10:09:17 +0100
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
Subject: Re: [PATCH] ceph: don't treat every LSM as one that uses security
 xattrs
To: Paul Moore <paul@paul-moore.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>, =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?=
 <mic@digikod.net>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 ceph-devel@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhipeng Li <qiuxinyidian@gmail.com>
References: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
 <CAHC9VhRv5pAdNWCh2jk4jQozA8tWWyUW5K6ea_MEvKCRR8HMPQ@mail.gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <CAHC9VhRv5pAdNWCh2jk4jQozA8tWWyUW5K6ea_MEvKCRR8HMPQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Paul,

 > Aside from the fact that there are other LSMs beyond SELinux and Smack
 > that rely on xattrs, we try very hard to abstract away individual LSM
 > details in the LSM framework, and I'm not sure this is a case where we
 > want to add an exception.  I'd much rather see us add a LSM API to ask
 > the framework if there are any LSMs that are enabled which use xattrs,
 > something like the following:
 >
 >  bool security_inode_xattrs_used(void)
 >  {
 >    return (blob_sizes.lbs_xattr_count > 0);
 >  }

Agreed, ceph should not know the names of LSMs. I'll move this into the
LSM framework in v2.

I don't think lbs_xattr_count is the right thing to test, though. It
counts the xattrs that LSMs may add when an inode is created, and EVM and
the BPF LSM set it too. EVM is LSM_ORDER_LAST, so with CONFIG_EVM=y it is
set whatever "lsm=" says. Booting a 7.4-rc2 based kernel that has
CONFIG_EVM=y with lsm.debug gives:

   lsm=            blob(xattr) count
   capability      1
   landlock        1
   bpf             9
   selinux         9

So the helper would always return true on such a kernel, and "ls -l"
would stay as slow as it is now.

What ceph needs to know is narrower: does an enabled LSM read an xattr of
the inode in d_instantiate()? Ceph calls d_splice_alias() while it handles
an MDS reply, and a getxattr that has to ask the MDS from there deadlocks.
LSMs that read xattrs at other times are not a problem.

In the tree only SELinux and Smack do that. EVM has no d_instantiate hook.
The BPF LSM registers every hook, so looking for a registered hook would
not work either, but its d_instantiate hook is not sleepable and
bpf_get_dentry_xattr() is KF_SLEEPABLE, so a BPF program can't read an
xattr there.

Would a flag that the LSM sets itself be OK for you? For example:

   /* the LSM reads inode xattrs in its d_instantiate hook */
   #define LSM_FLAG_INSTANTIATE_XATTR	BIT(2)

set in DEFINE_LSM() of SELinux and Smack, collected from the enabled LSMs
at boot, and

   bool security_d_instantiate_xattr(void);

for the filesystems. I'm open to other names, or to another place for the
flag.

Thanks,
Xiubo
