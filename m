Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164589;
	b=VXODatv985QJ5CYXzP58gkQYdTnPPK8257tp9LrZK4ien3T0gcUb8nsGBBrOZWktob4J
	 RlAAy47W9KuZrmGeQg3LD+lsjaIGyPhfHZuYpR9woqirwPEKq+ZdTpZcvLvCT7NMfEGdO
	 IgeS4QDMSZX08Wj2QTmFdKUiqMqzKWfc53vGHZuJb4B0PSSpTpT7QAQlzpoyWFOtpJnh3
	 cibGOgcsgxLvtXeD2fESznNyC0hvDYrdT2edU9qymU+NOFMu6M0ZbNsqx4Ge+Pa6vHN11
	 hH30QQ586Lh63mYM4ZXRQrdeWTnOhMhxsMJ5J64DLja4pohuhDTU6D52orj7fXTe9cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164589;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=TAbToZKeJBqG98NxiC/f3bwMEWzBue+KOj7EUoC18Ss=;
	b=FFnx1RMeTlcTIqLCVXQI1Rz2UdgMwBAh+o095AWr+bzWNQITYv5m70cY7K5tRXNuga5l
	 6oFX78ndLc6ZNELf08tqiyAR79VP0Qtv6dmoKg0Si26QH9RX5Ssq0DdboP/lTHXbr/iTC
	 rGrBZfK9eJblvNbwDhyZHIrmii3QU6L2x9mt+Sqv/7pW+gZzqK2jzBWDiiBf4LJwgUo2t
	 aGNr709zK333tZrFAjTc/9ZX9lxiU4ABEG6qyF8uPOjq/ZXJKNMREbWi+hN/02IcRh7kp
	 079LOkJ9D7NGEjyzt6/7ka+H79Qm1dZfPgSnGO43zYcsf4cg2x8vwfwHHmMUGOaEm+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=qp13muwZ;
	arc=none smtp.remote-ip=66.163.189.90
Received: from sonic306-28.consmr.mail.ne1.yahoo.com (sonic306-28.consmr.mail.ne1.yahoo.com [66.163.189.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFBE606A31A
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 22:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=qp13muwZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796164587; bh=TAbToZKeJBqG98NxiC/f3bwMEWzBue+KOj7EUoC18Ss=; h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=qp13muwZzax1QLnKxNPBqyUQXrzbwaAK5Cqzu3JGgv1ux1NDMDAwl8dyCNyGyPZXz99Xe29x3B3hqQcHDpgnxuyW6KrgDpia0FW+vY3MjZG/dLYrKmtEY06rIO8BlpjyNcr0SE956nAZzPTnpHvB8PqSC8bY3EsrbxOG2vDtIe8ZMTZmPYgN//9oa0KwBMXO4ddh8UzPjZRnTNcDyiLLD07GAneU6qYmdWHRUcqIvbYmcALwNw402dtZDwu+yk42GMbA6adl8/uhjnL/8+SAzxk6DSlumd8F6AtXYFGMHyreK8hPcaY3leI1YHL/PlT75GbzaFl7QowZnYYSg8lIAA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796164587; bh=bOWY1jc0D80ewVgPeEJOGlD/EJ4r8Nrlt1JhgQIkEyV=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Zk/oKN6CpNPMslsiae/JlXo/Ka2d95WBexr7qtDe9RYdp+ozZXvVxgXfbCii56jI6CoEnYDct+HkA7EScZDQMXh5oCF89W1ZVl4+IWkBeBisw4MR4PKZxkDi0e6kj5xbph3/vR2M7sJOoUvYl1jgc/0sd7Xga+eLQUDIAByYcmwPl8UyLZdHAtHERzJsjh5z+2ZLKdR3kFV3IbNZiW8GfK5NxdlDBBazbHV4oM/8inAt1toc1orpCNuTsLYaF0yTV19njZwjg/ha6m64xIjGySNG+LxlAFKqF6pYfPniDeB5Gh7LRmqCeETZOSMuML/CLlX++S4ElyRjILZXAa50aA==
X-YMail-OSG: 5aUbzSsVM1mtdh5eiofEGbbxWyX4aCvuKnaJZIghjqbHbop49_YsZQXzi7_Vs6D
 4wt6pKQDIoTm1ChuQR0kDOWAwedvCuE7qk5sDRTniLi9NMTJYbTQxUnIonlbjNIHIgPhwQ1O.w6z
 8N0ZeYJY0QR598EpBfMQ3BxbGpY6qBAagCw3G907ZI4U5a4.d2h4gACSKUOGOKn.GbDFPUM7GaoT
 d8xkkxoHhvzmaNus7UcFA_zwiggbn0jQDUhuy1LaojOguPvkOmGTcE7XD2xN2_W9V5IxhpTuDmCK
 xmPh3d9aaTF529bjjkZVWxKWwBcBRFqcNggLl2Rnb6wvowwK5zV1bGRk6JwMhJ_vHOUFfMj1NCqp
 87Tp3Dg0e6O6JnSOAbqcv.1fRBV8AQmRFpfp8db6J4kUxX7mnhgfqyEvImAnjzDKhHIWn1tWIGj4
 G2jSnsyOUKWzTkoRQFdc_ntPEXVIxyWBsa.gjPwE60HSsfef0Px.DR85ublTjWnYoilq_afa8Vwo
 .oAas3Me11pEy3rhaymRrxeSxUzmmuiENBucSnrXIBflJQ_0aeuZ9vdA52X.EzRbWDPafx7SDzlY
 xNimYTiVnpUhEffV9aq.9WWIwBhKiG76zmivc7NDKxgGIGSGcqM7NiMtkLAV88QjxzQE4Hozyw_C
 EB09eiq5CcZ57JkWvPMI0SoWSl3lpBkPzcH_A1319Tj4xMnJvZV9tidko0XaBc2wIMQniwf5k3eu
 AxeR_Rp4igMIVN5Gvtsbk8n85oVrBguAZ7E25bykt7OJScQk5PpPy8RAx5jKg.MqC9YO4VsNL7Vi
 fVvYMh2X4h1OvDvSyjy5tHAKWkVQ1hLQJFv1Dk6URxnoEuu7rzwhriu9teXzxzJwCdMBXkP6Aph6
 dWePAIDDl198R5PmefCFKkndSbJBtui8ey_dkIJBO.7o2HGBdqiE3ELNZp8G..PM6H1ceu6UuDwu
 1jVSl9Zx3.T5EVnPkUabYc4tG_0qgUgP5TmW3mE9HXn1ettTO_JNDVm7SH5K3bJh7OyVCsPbn2IY
 dWx1OS0umYFsCf61DtPlaePs9KqLd2eJSjiKWC7kakdehuqF6sDM7OOu7ITzWiZZRxF8i.5rG_HD
 bXAFTp.F9487NV2jyGlwBjBa1ellKpxKP1UpHpmB_rr72wCESuAJZpjqZQs3UNKaabDvql3oSgni
 9f_hu887zt2qOfrsy194UUb_1_nEbyUds3Fajjxok1wrZwrX4SJMsOi_lIv3VwJ_1UwYdXq9w5D.
 BCfkdpRtZFTFCFHzPwsP26H_BjOMCKk.i8gOdr5ApYlJC5bGJ604cTDxne2lMZK2QYeCvZ0z1oPh
 Tj3hZjZXO7G7jcHxawu8LjGS5bM67t1sHMzCUtzP9z3CYoJ3H8ewYvQDTfMzYk7Ea61Sf9RfzP_N
 me7mLIOOaCHrV6LUmOTafA5yc1PYcJHpqXfhIZWmPOCz0lYCpvKxuOCx19.ZKDlX1RXW5px1SHBp
 6NPr.d0JocBEfQkQlsGZ.J0bblGvR6xxtNIb75bokF5dROeQEOafxW7UH3spoe52ihdgwR4EY1gc
 I9yHjl6mgcUFYNLt6CWy0bR9I5xMxap6KT5Pe5efLpDPfCNqB.0i7VMs8gk_Fnq_VrkrJBxjzXjm
 etIXjt0_kGBcEP4m_77QQ5LSp.68If5nQhBjJ_l1PdthHdpD0ERpZBN8dGRxt02e4cpRaAGPFRKl
 a8lImtT71goTxuVgY2OVRvEw48b8ROk7D96leHJtCKuZ.Zjp4eAhbt9a_LMOa4QbnFncsa_y.KFk
 6thZkIGRlfkSCciAN4A_8Dm4aV7W.HyUVW.6lwcBxuKakqxmjW4SPQNgIRT_q0AzartRSey.8VQp
 PQVkJVZ.1DRyzkuyRTkXrvMTf2MXWwAFLTPh4DeoCpmBnpkjytgKKJKTzy8kgIAoGP37t3BOhUoQ
 EEwifzOIFb6tj_GKj9oxFku.I8zW4qrEH5H2SrdNv.Wxk.WHxcwnEUyqQAJFpFnHoZH324luCU_p
 anUwrzSdVmcddG_f7To6wWUHhBu4HDRy0UK7ok7XWkJ.J1eWxwW_aFueIih03IEvIBXJGV.aR1eg
 eOnhIpFRn_mG8hQ4ZfAKwTueVlGxHhVJcOjXWwiURBO_.wg_KfnOb1rEHqIOdshGNlV7bj3P7Yw9
 ThbxZ3Zj9v1ge2lgfZ66pwStZcffle5Hcl1UREHNhtxz8ymz28F1jpgDINKmDaJhU0nIYXGzCQ4F
 PFoLTbqcxD6cc_mPAMyUCkxiyMnmJOXmqxF39QUh5vAmXKkc1liNjahe2PmdMfOXHZNx8t0zJSwb
 4h0w-
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: 3610b343-ac99-4ef8-a46c-209b1439e6c7
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 22:36:27 +0000
Received: by hermes--production-gq1-7c58b65db6-scvq9 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 5790706e470f103bd1c35caf4a907c52;
          Tue, 01 Dec 2026 22:36:22 +0000 (UTC)
Message-ID: <75a01eed-8f59-43d3-b681-7b54c92ffd1f@schaufler-ca.com>
Date: Tue, 1 Dec 2026 14:36:19 -0800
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
Subject: Re: [PATCH v2] smack: mediate file attribute syscalls
To: Shawn Shao <shawnq1@163.com>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org,
 linux-kernel@vger.kernel.org, Casey Schaufler <casey@schaufler-ca.com>
References: <20261128082823.3074924-1-shawnq1@163.com>
 <9cd7e2c5-22a0-45fc-ad41-56bac8bcbbeb@schaufler-ca.com>
 <20261130074845.2537541-1-shawnq1@163.com>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <20261130074845.2537541-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 11/29/2026 11:48 PM, Shawn Shao wrote:
> Hello,
>
> Thanks for the review. I added kernel-doc comments to both new hook
> functions, including their parameters and return value.
>
> Smack lacks the inode_file_getattr and inode_file_setattr hooks. As a
> result, file_getattr() and file_setattr() could bypass Smack's existing
> read and write checks. The patch implements both hooks with the same access
> checks as the existing getattr and setattr hooks.
>
> The reproducer runs as uid 1000 without capabilities and changes its Smack
> label to Subject. A stat() on /mnt/secret is denied, but file_getattr() on
> the same file succeeds. Subject can read the Control label but cannot write
> it. Yet file_setattr() clears flags on /mnt/control. Ordinary
> open() checks continue to be enforced. With the patch, denied calls return
> -EACCES, while permitted operations on /mnt/public still succeed.
>
> Tested source:  v7.3-23903-g7cd8495c0f162
> compiler:       gcc (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0
>
> The CONFIG_SECURITY_SMACK-enabled smack_lsm.o build completed with
> KCFLAGS=-Wframe-larger-than=1280. The kernel-doc check for both callbacks
> completed without warnings. The behavioral reproducer and console output
> are unchanged from v1:
> https://gist.github.com/shaos26/fbf8b7f663ee82593d7d41623aa2e2c4
>
> Fixes: defdd02d783c ("lsm: introduce new hooks for setting/getting inode fsxattr")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Applied to smack-next. Thank you.

> ---
> Changes in v2:
> - Add kernel-doc comments for both new Smack hooks.
>
>  security/smack/smack_lsm.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 44 insertions(+)
>
> diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
> index 3a4a33568297b..493d66f83e96a 100644
> --- a/security/smack/smack_lsm.c
> +++ b/security/smack/smack_lsm.c
> @@ -1311,6 +1311,48 @@ static int smack_inode_getattr(const struct path *path)
>  	return rc;
>  }
>  
> +/**
> + * smack_inode_file_getattr - Smack check for retrieving file attributes
> + * @dentry: file to retrieve filesystem attributes from
> + * @fa: attributes to get
> + *
> + * Returns 0 if access is permitted, an error code otherwise.
> + */
> +static int smack_inode_file_getattr(struct dentry *dentry,
> +				    struct file_kattr *fa)
> +{
> +	struct smk_audit_info ad;
> +	struct inode *inode = d_backing_inode(dentry);
> +	int rc;
> +
> +	smk_ad_init(&ad, __func__, LSM_AUDIT_DATA_DENTRY);
> +	smk_ad_setfield_u_fs_path_dentry(&ad, dentry);
> +	rc = smk_curacc(smk_of_inode(inode), MAY_READ, &ad);
> +	rc = smk_bu_inode(inode, MAY_READ, rc);
> +	return rc;
> +}
> +
> +/**
> + * smack_inode_file_setattr - Smack check for setting file attributes
> + * @dentry: file to set filesystem attributes on
> + * @fa: attributes to set
> + *
> + * Returns 0 if access is permitted, an error code otherwise.
> + */
> +static int smack_inode_file_setattr(struct dentry *dentry,
> +				    struct file_kattr *fa)
> +{
> +	struct smk_audit_info ad;
> +	struct inode *inode = d_backing_inode(dentry);
> +	int rc;
> +
> +	smk_ad_init(&ad, __func__, LSM_AUDIT_DATA_DENTRY);
> +	smk_ad_setfield_u_fs_path_dentry(&ad, dentry);
> +	rc = smk_curacc(smk_of_inode(inode), MAY_WRITE, &ad);
> +	rc = smk_bu_inode(inode, MAY_WRITE, rc);
> +	return rc;
> +}
> +
>  /**
>   * smack_inode_xattr_skipcap - Skip the xattr capability checks?
>   * @name: name of the xattr
> @@ -5185,6 +5227,8 @@ static struct security_hook_list smack_hooks[] __ro_after_init = {
>  	LSM_HOOK_INIT(inode_permission, smack_inode_permission),
>  	LSM_HOOK_INIT(inode_setattr, smack_inode_setattr),
>  	LSM_HOOK_INIT(inode_getattr, smack_inode_getattr),
> +	LSM_HOOK_INIT(inode_file_getattr, smack_inode_file_getattr),
> +	LSM_HOOK_INIT(inode_file_setattr, smack_inode_file_setattr),
>  	LSM_HOOK_INIT(inode_xattr_skipcap, smack_inode_xattr_skipcap),
>  	LSM_HOOK_INIT(inode_setxattr, smack_inode_setxattr),
>  	LSM_HOOK_INIT(inode_post_setxattr, smack_inode_post_setxattr),
