Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443935;
	b=B/0nfxG79ZvCwL8YanXJlDEBMSF3+mtnueuOuhlHo0b3WNMZB2i0ijiGaz+TqSV/oGxl
	 MxLD+NOS1d8+UHkew+C7LCbq7X/UdcyMMTkjN5zhdGfjndwyWltI9/Qhi6ULqnPj6hIYT
	 g31mPpt6SRgbbcccWNq2lA2nYV8LBEC/da6xPTd/pvNoi6d4snjFQ3Q0NP0w11k9yGted
	 W2oyqsi8kQ370frWEky9x7RMfPRH2Ewj3fMSTAyyc4o/93KZNTdm1ze0bTtdSEZtVpYYP
	 insHczXu4ODqNMEI2xKQvSTTzIbxAC8wfDfiEX2dCJlonvfOT9fREKl7+L/Qqd8p/sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZS3kfDbA95EwCsD9nIPl8h1WMH9AXk8c3o+B+o5THVk=;
	b=QGlb4uac2G4J3u86zAM5DK90EvOa+Zw7WRu1VoVXZ/DE1nyXxvBRM0nDcDM58sTCk/lF
	 sOEg07+Pnh5QN6xkyLqVZEMvV2ULY++fZNHvTsKdR1FJJiA0rzti+YjykZ3JUMdM0PUzU
	 FMHvt632gNyf3ZDVHrEGPcNSO+xRZW+JaifNWQP+pNy8YpmpUqfuOS+Vl5PAim729jZo8
	 iVsW9k6XVTy1QBBqWXha435HXtkmw1y5M4pK1heRWp3iWlvWxxhAWDKWEMYXRDD1XX0Gq
	 TR3PIelcN5xFXTPGKLfuKq+7kaPTVfDngwVhlDb9dIwK3T0E0pJb7kK6ccSzscAUtCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9imr8aV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CB2606A334
	for <linux-security-module@vger.kernel.org>; Sat,  5 Dec 2026 04:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9imr8aV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7251F0092B
	for <linux-security-module@vger.kernel.org>; Sat,  5 Dec 2026 04:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443935;
	bh=ZS3kfDbA95EwCsD9nIPl8h1WMH9AXk8c3o+B+o5THVk=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=O9imr8aVwKoS9pzYO3obyWSm5D19HBlmGGFeQFmq2b0qTnioVa+UoHq6UvxY9Qdff
	 QXONctJFiPOFjzP/5ZQ6Qd2F6hkKMiywK9ZvGObbAhIRx9OYkpP+lnA/NpT8AI57+g
	 l/Nq8R+RS02aCGY7QaNWfi8aaWL03ROPdocRlYQBL+qdApVD/YIbrb3BIar4wWGl0m
	 hxIfsCkmAu9mAyBKA+TT0ilHyyoPWi6Fzp5WqyS1wUjkUyBzRZRiFSi9YCtiahLzxm
	 uJMnzOJXBpfv2aeaHF5NBtCIoia8te2GxS0Z9yxNLp9rY5dlr1cQHUMhkQb2e1kiba
	 4GXNs0fluRhYw==
Message-ID: <sashiko-outbox-251059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 00/28] runfd: Staged namespace execution
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:12:15 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 28-patch series:

- Patches 1, 6, 9-15, 17, and 25: no issues found.
- Patch 2 ("userns: Add NS_SET_IDMAP ioctl"): 3 potential issues (1
  High, 1 Medium, 1 Low)
- Patch 3 ("mount: Add mnt_ns_get_root()"): 1 potential issue (1 Low)
- Patch 4 ("mount: Enforce mount_too_revealing() for foreign mntns"): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("mount: Support MOVE_MOUNT_T_MNTNS in move_mount()"): 4
  potential issues (1 High, 2 Medium, 1 Low)
- Patch 7 ("mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS"): 3
  potential issues (2 Medium, 1 Low)
- Patch 8 ("apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind"): 1
  potential issue (1 High)
- Patch 16 ("exit: Support P_RUNFD in waitid()"): 3 potential issues (3
  Medium)
- Patch 18 ("fork: Support CLONE_INTO_RUN in clone3()"): 6 potential
  issues (4 Medium, 2 Low)
- Patch 19 ("fs: Support FSCONFIG_SET_RUN in fsconfig()"): 2 potential
  issues (1 Medium, 1 Low)
- Patch 20 ("proc: Implement ->set_run() fs_context operation"): 2
  potential issues (1 High, 1 Medium)
- Patch 21 ("ipc/mqueue: Implement ->set_run() fs_context operation"): 1
  potential issue (1 Low)
- Patch 22 ("security: Add run LSM hooks"): 4 potential issues (3
  Medium, 1 Low)
- Patch 23 ("landlock: Enforce namespace use restrictions on run"): 2
  potential issues (1 High, 1 Low)
- Patch 24 ("bpf: Register run LSM hooks"): 1 potential issue (1 Low)
- Patch 26 ("ioctl: Register the runfd ioctl range"): 2 potential issues
  (1 Medium, 1 Low)
- Patch 27 ("docs: Include runfd kernel-doc in the userspace API..."): 1
  potential issue (1 Low)
- Patch 28: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 2-5, 7,
8, 16, 18-24, 26, and 27.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org
