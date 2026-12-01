Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164939;
	b=pbeH0zCIXFp8EnL+aZtbKJhdF4p2cV+WUrc0KcLmLLICS/La7Gmn/VPsPxAB0sd0HiIB
	 H1yBuhgriq6Mqq1n9Iby1uXK8lyp/E/kJuzcqw5OCQtddrXXyWF/rq1LK3XZTcRXbidk4
	 0TRzDKK8A4PRAHk8TG8iPaeO+tDj4VGR6KXj2QjbN2n8mu+XV1kEkA6S3Uv/M4fI8Bp9Y
	 UVs9JXT6PZYWHuax/cQh/UHe9oYEP5U1CbJZY9Aee7tyjsEazQNDhrAfVys1KNlW+yGyN
	 XlOZrdaCzCQ5nlh450IS8yOSwooMNqjasLHCkkI+TCqZ9X157g3NKooYIgA8LPHLjZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164939;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=2zMyuNIk2ErGOTFUqy6/297QCnHFPWyuuWSmSLBsMMQ=;
	b=e9FuyfFjA1lLVhSjzEU/k5ZOIqnl7fb2kWbJoBYPB8AZIp3R/ejQYlbdpEskJ2Ka2c5g
	 NPn94Usk9iVUwmx0few7EXeVqliJonb3p/9qRSCVlhKxvG0OXl8lu257Rnx2QV67Xu1Dv
	 5eJY3Y2KpAyPr9pXwufDRPBmVwsT2jpHdkZSHvu6pbuvSxPcLkhRDqKi+o3idB3za5L22
	 W264Cq2Qc5CsgIWFb61E6KXkoy+6NuciDeTl0o2FrEc/Vx/onlnyIDV6UI6GMOfg2PA9J
	 3+Bd2HLe5KDg/xXpS01Qr+avSObtlfjxqLRoExYsyty2JOEnSiA/1x0stwroV8dje+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=dWaDsBaC;
	arc=none smtp.remote-ip=66.163.187.38
Received: from sonic308-15.consmr.mail.ne1.yahoo.com (sonic308-15.consmr.mail.ne1.yahoo.com [66.163.187.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5AF606A323
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 22:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5AF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=dWaDsBaC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796164938; bh=2zMyuNIk2ErGOTFUqy6/297QCnHFPWyuuWSmSLBsMMQ=; h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type; b=dWaDsBaCMyKcaK7CoFI+4oGl5el19XZw0lKRWKAjoIcRr5zBPG4QNBGa4bfyNr18hfD4s6T3qfkZ1CQjkOyngrenXgCPSFugE/U6j58yOQaziDQABqWSgNKC0sOlFJaZh+fyJEozu7GlV/yU5d828rWHDp0ozwbqpqFj0W6VyjtCZ7Hh/fVArv5QP3o2/+NwkR9f5i5nrYhCROGUuyhpKAHdp95MqtUcO1SQJXxgUv6dLB/4t0nVC+hIcMkULuKLzELGZCAipKivPzxOiukKDb/at7NXp9X/f+swp15Cdy9JydeqJ8fRVp2RucSxjjA/JhsQNcZfv2w7OLCg3LMbCg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796164938; bh=87rWGXT2kWQWsY7yvwe48JBkTvUl38iBcOIX2+vKd1V=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Ew1ag6oJMDd6nRmLuitOpJvhncW7GKcPAyvzJAABVqBWIR+4+KPUWRHsobb3wgQ40U4iBUtm9+uk4p4P3nP5EQxihLqTgcgWLuVaOV1btj+KfgsozfKbFrYBOWzNUgeDGYJenIwT8iLMsJrgC/pEmZWn15K3RRKCcon0Tl3Dzk0h7JbhDSfLQsNhCr3Cw4KUo0SfqnNmyPhb9pDyCjkOqLtx5sbZlahniUAMEfPX8iZV2ebn30IGabUZHIucCoPX3EQ/mxD0ABTJ5N9b0ML4nuxa7FMOqYi2sGsI0AoD19rDrdTajI4gpI9z+aRmTWGNwVwgauL/j12YV2Zvh0JgLA==
X-YMail-OSG: ypdslZEVM1kUE71fBlJpH6sDpDEBdHQi._b8B9vYPu8twmWbMk_TC_MmzAalp2C
 pQ2Lv5TLaaYSa9c6SYUisIuPB8y_uVfb0S6cZRO12yG2vuP2CbvnEPZBLBJwTxOKRa7D2hGldSg_
 gDbBQBwFDXFWFPcQ72skFBkgTMYijV9yQ9XQ9VEsUMZpK50zd3NnUGHptWMEOsAUfrTu.cb7AgH.
 X_Xu8GavbdhCOWLk_ssb_4rJXMASwWt3.eR38ZiRIhyhfOaxBfI.FVhwG.8FqsjpNcuneWkiivTU
 a3yCfKDGq.3OoCDuBXGuEyQmyMSQdltnHVY26zYHzuexetEIJNRYF10lJtZlnQep1fYW1ew6EO.L
 UzKjAcA4nugNld2PVWtVw.lpRmAalD_Pz8ScJhsH2RFsXExW199OtNlb84VB852ID.2W47I99WTb
 f.5z79Hf54upUYuou15Jl077I5_NIL0z4lC0Vb2FT6GI89hyx6vHSEzZDMyZOEx3Rldmh7iTt1Kv
 S4PhcLS7sENzErZa9jqBaPYcsF0hPzYMNh2DAPEcAUO3FSCxC8wxt7bf8q_HRDU0ZTYWe98_yjn6
 vQ0SuD59J8y4KFMbDPkss7No4.TkZiW0Ii4lulAGe35WMEyjkFPXxa3nu9Osqlhd7L5ngS6nCJAK
 .4DjTff9WVyv2X1HX_C9EipgBG3QoSK4aPCdwvYgwgiqErvwhyF0dIkvhMpvunJXsuTDOec5LxC4
 V0vKAC8m0gHSGKRmbSDsZfYwfJaX1lSnSDlNQDyYgSCK3fcuE3p1vM7I0oxIB9Clg6miGxS2AiM3
 xyv3X0Gb6GpR_STMNZLSO1f2WOJXnQ4MIfuiRJNTVSb7qDjJeoje5uYftDaYMWG85a5gpc2yRiuA
 hFHLHfazLpPqcyoV9MFWW8kifZ9J7b9oQLHnzfNlrVFnXBX8Lpc67tYg1BH0Tmfg9CNxUBpPv6vj
 YpN63ByK4QUjBJ64HJLE_sqEVu4PlWwACpN6GzMsnul0zxgIvvutJyhg0Qa4CsAXcPywhDj2nczZ
 i98KeO2nvx0kVryE0rT8qWcZEmWhxrrayehL0nEf670TlJkwuNjTvHuoq_.RsBDsYL2jlooarli0
 I1_MqsY2._uHqZhmIBe._EWnkv33uqBIx10jIWbtDd0CvQqXu8mM7VWO6S3frcR3qYzJ6XmUtNG7
 mDjUFSsKKDjP_KQHQI9HLh1R3hej5pixbIyCTHreSivJfiUjBb1M31qk4Cj3ZODnhGBBuQv6KYbN
 BC4GDiilZDYzFp3uFJQ7r5NiroGxHbMwnbyn0zR.QEgtRxlV4PyAt5tA1dyxylMlQiRJUrBe4Mzi
 5oUlLDXWYOr.LffrbLWWZD6TeUwSMj13VH9fo0Vd9b6Xhs3hmDzhDQflk26grhJzfQPhjTzd25uh
 JfgwCCKaGEKJEzpoiZLvOQWSEKFBakabiTiPFgei61QmJwoztKyYGfYQoonrfYwQCJvB_b2ke5JP
 8p8b9kXKnJdLpJYChtD4yBRnjzJZqlACQEcEk7Hdm_81ZvvDFTiXrSIb4JFslZhDr_gF3t0SyvtM
 T8cNluPnFZSxawhgS9Z_wDxeftx1c5mct_LS6tlMYUwp8nrVB3vy0_B5J6fHY4nDCCdJST_3liqV
 VpLwQnrckxotsq74k3MTtr_feIw77D7u8FdeIdo6iL5E2IWj6syd9ynpz5a3Y7zt3rpN46sR.oPw
 2r1Ly9l1bqpPWqQNrU7t0LTmliEEqHUFi0jmdTPirEQAtJRAW2YqOMySr98pTVXFO2DDkU3QSlU7
 F5eGhN2Nx0JbpAQQtj1XmQ7v7Ya8yzq2b0Gco3X_gvfBkUCCN1E_CCXXlEjjFYJFYiLsZSW6WPJ7
 PFc0.dktjcLvJ0xyN48jrcFdhKLTdth2CELxvbDMeWRDM4tTjbO0uGnHLtuALu_drDlu_Yfc6sfy
 GyZaWa0vUTObuLF.b75mket38utR1fu1AwjS2oWuonkU31P2eFn0FrxfzAYHMQPTKJwlHUow8BKw
 i2w2BKeXVLT0yvA6pw49hn24wa8MjRB_LmPHrkKVr_CqsacKSq16z0ERjTFEJVuhJ_sWXwOFy_ZK
 mGokxIDihMiUAivGjvdp0Fbn442roGWSwp_x9ao5MkZhZVbGJTVW_nwQJBrwBuI_pwzBlRoygjYx
 NkF5k9JnqojH4fs7ZbonrNqIjGSmgmtrTW5gakMkriok6DwUo3MNB32nywFgmCiTFDq9GQhx8LVM
 D7aEku1VOCYYs_3d.Gt0RI2oeWVTdR6dEreTue0IFXy7vaxPE3.Hr3RdpxF.gUykfLAjkMMXI5Ti
 OoZqsQxeQrghR6_SLjwNp3w--
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: 9855f79e-7172-406c-a60d-3dcead3fb672
Received: from sonic.gate.mail.ne1.yahoo.com by sonic308.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 22:42:18 +0000
Received: by hermes--production-gq1-7c58b65db6-hw9r9 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 6a9dd2a40f012f4387dd5acfb3e86299;
          Tue, 01 Dec 2026 22:42:14 +0000 (UTC)
Message-ID: <8122a6f4-237b-4324-af55-980d76a93efb@schaufler-ca.com>
Date: Tue, 1 Dec 2026 14:42:12 -0800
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
Subject: Re: [PATCH] smack: reject relabel-self writes from io_uring workers
To: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E . Hallyn" <serge@hallyn.com>, Rafal Krypa <r.krypa@samsung.com>,
 Zbigniew Jasinski <z.jasinski@samsung.com>,
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+fa63184795283ac3f842@syzkaller.appspotmail.com, stable@vger.kernel.org
References: <20260919035351.88453-1-ngocthang2710.1999@gmail.com>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <20260919035351.88453-1-ngocthang2710.1999@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 9/18/2026 8:53 PM, Nguyen Ngoc Thang wrote:
> smk_write_relabel_self() calls commit_creds() on current. When the write
> is issued through io_uring it runs on an io-wq worker, and io_uring
> override_creds()es the submitter's creds when they differ from the
> worker's. commit_creds() then trips BUG_ON(task->cred != task->real_cred):
>
>   kernel BUG at kernel/cred.c:376!
>   commit_creds
>   smk_write_relabel_self
>   loop_rw_iter
>   io_write
>   io_wq_submit_work
>   io_worker_handle_work
>   io_wq_worker
>
> Even without the override, committing creds on a worker would relabel
> the worker rather than the submitting task. Refuse the write from
> PF_IO_WORKER context.
>
> Fixes: 38416e53936e ("Smack: limited capability for changing process label")
> Reported-by: syzbot+fa63184795283ac3f842@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=fa63184795283ac3f842
> Cc: stable@vger.kernel.org
> Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>

Applied to smack-next. Thank you.

> ---
> Reproduced under QEMU (x86, v7.3-rc3 + 00834fcb20d0) with a small io_uring
> program: async IORING_OP_WRITE to /sys/fs/smackfs/relabel-self to spawn
> the worker, a direct write() to change the submitter's creds, then a
> second async write. Before: BUG at kernel/cred.c:376. After: the write
> fails with -EOPNOTSUPP and the program completes.
>
>  security/smack/smackfs.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/security/smack/smackfs.c b/security/smack/smackfs.c
> index a72bc7fabea9..0061220e2d00 100644
> --- a/security/smack/smackfs.c
> +++ b/security/smack/smackfs.c
> @@ -2678,6 +2678,10 @@ static ssize_t smk_write_relabel_self(struct file *file, const char __user *buf,
>  	if (!smack_privileged(CAP_MAC_ADMIN))
>  		return -EPERM;
>  
> +	/* commit_creds() must act on the caller, not an io_uring worker. */
> +	if (current->flags & PF_IO_WORKER)
> +		return -EOPNOTSUPP;
> +
>  	/*
>  	 * No partial write.
>  	 * Enough data must be present.
