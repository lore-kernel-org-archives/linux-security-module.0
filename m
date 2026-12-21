Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828282;
	b=vyCipYEpba9GqmHgHaVTZklfVSfquUpH9hPqCztrXh6fKzqrudZ+iWawSsULUx6IxNoK
	 /VOzWsdmL6uUZGuOWD06952OvCYz0EH5D048cEWfl5AGhqv7mvFEaEEdLvYFD5mcg1xNb
	 RW3dZgx9o74rPIz3sstd2sbDV+BnTOOKWPxOfpiV51ebkuqK3YXlWO7lhGFqfBbTqOxV3
	 o5daFL9UniDVkI2IIx9etRsEtsgOATbEiSTw3BefQ85yMUVjPE2aee3yQTd6YYWpxYqOd
	 Cp0Ci21lKZ7qiT/U3ArIrSDTeh3Mqaa1OGyAMzcUTPsdEI9CDRZGl4H6GE8LoiwfUmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IVwRD8ay9zxiqDaTb8JLkQk1Mi4eGXwQ9iSf79RApaw=;
	b=vOxwdc4+8yzNkFGdp6KhCC5XZpDxBlTq50115HzSY4JFIBrH2prpYyVkTDjjpRsGq3KA
	 XnzwfAvhv6R51yLI+2rArXtS7P2ZuwvEw0PXTjEiitIejq19r3SoN8R7kGwACgHlLabNO
	 dzr7hIBiEaHa75qiHf+nsCoX0vErQRd0CGOAiMquB2Qxe6oTWnJFs+IL87FTkBUXVTiVa
	 soirQZ/5zkCrcj+MLClUVBi12+r0jGpbuTmqG3R30rLUYf2vAYYlkAfT9noNi5A7uo++y
	 zctDKORq+2LxI4tWHr3Wb4X9FdBFzJGX1jUv5hj+0EX4H17c9ZzAZNnQc0yjuiIlMuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o7wnW/hC";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93285606A337
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 04:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93285606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7wnW/hC
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2282136eec.1
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 20:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797828282; x=1798433082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVwRD8ay9zxiqDaTb8JLkQk1Mi4eGXwQ9iSf79RApaw=;
        b=o7wnW/hCWOv/b9+qaDO6x2Z40hFYKTB65aGR6Vce6k9TZljlshC33HDpTgJaUyBUGT
         ruzvOvlvvnTl87gObv2cMdYgBv0POVMZaixMZx0ql1fKc/NKf9psQttvOkiyJJgaU0sF
         thlG/8qhmaKRej08YuOFEYNaaXXGi4Bqbz7BvCaGzYGQcFxQqPtDcdn3fCleOZiczOgr
         5Vv7hvejtfzq+wISGoXmsIYHCvDNZUkYO70kxtJGQlJEaARztJDPsSq+bdyINB09VM1z
         AcWY9jtldSDMWwwIXOcwc6zCnEJg+fQP6ijaXd5k8RoP7bJqEosUV0PUoSzfvdXvtx0X
         66qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828282; x=1798433082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVwRD8ay9zxiqDaTb8JLkQk1Mi4eGXwQ9iSf79RApaw=;
        b=yvLjlwrlIs1EeSE8vyWFL3LAEWLXqy+9BXmeXC4JAZ0Zni7vFnQZI+Rv+CkOwfhcjM
         LvJH4JuUu34688OYF0lCkIzPEpiXKIP1aYueTR5/9MZJd+BUCrY5/gxLFi/L8QJiZFOx
         Wv2Q35VHI4ohJrHXE8OCJRZ2LL++DkcO5REMTiGXTu9ZO/mRhHuJTftN5MkdKuMK8eCL
         YG19YoxQaP5WQ/uVHu9TBKa3XDx3HOyBMIlT05x/I7QrdVvDG0bXAklXXpoM3ibKWMgh
         5ex9iLIEhnbwlv0LRJF+APGPtyi/9/AUAYDfiz2TcfYVRJYCjQHYxWsmmcaqMKeY4GuX
         dB/A==
X-Forwarded-Encrypted: i=1; AL+hErGCntkFbIObi7qEd30ZaLZMp3CPPw+/v3nVif3U60o2UhlJ5WfxVv4BOIiSTBUjOaM/++bgT3SryxmZ82uf5VWIQVXj8OE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd4tMJ9/yVBn4iJIKmMaV9aa3kw/tAHDJGdAHVP6C10nc/nVYV
	KCdyv4vq01zEwPwsqONuZnwg4Oz1rkaZvr0n2yHpw3rBotGDgesga51J
X-Gm-Gg: AZFdTZco4Ieij1H88XNiEKeFpMpjziRbkjjEjwyAukbJArhnYiVbhu1FwIiWKNWp0HL
	7hmztASl105mNnw8SPkLkkHE1xxXAynKz1/y1yMJGw6ACGJF3nT3XBdiV7Ia0rBA8tFkbd+gWSt
	owTGJJwtZ71MOj62EyWZNQC1Mi6i21V+ta+eQ+gwo+fqxyWqk+FD9XAwWFhJ4yuGs4gpM778FaH
	7PlPnuf4h2g8gsc+FiR4ywvYqmGvT8K3VZ+oU0Ipy9JgNz7KWNmUYRVTD0nqvu2mxJOG2rhx1iw
	OGoLTWc9PdUoFC7s03uhbIZ04nlETLPLLxDgyicGoIRtQ7tt0448HoitbsOwYpST1sKTRx0H1GD
	ZglfOSA1UKdTf3O/H5uALH5edlT6Mei2CEPAYh46JyYfF+SgIL0VW6IUj5X7wl98YT4nLZcmJ7l
	FlSGeeG3Grp37fFw3dQsnQVfNOeWcra53Z2BC50PDgLS6cmly/HGhBOq+8Qe+pl7gMHHOVKxEXi
	gjcEv4G0ATaZBNat7NM4tbsawt5MeXtMzq6ulhAxd2JLRi8Cu9yvcTBwxG8XxJO3FJbgIchSEyx
	1lRjaWLdVXbI5a8pQ1NxhqjbwuTdaZZ9xksnrwTHeOsjuP//zky65vZ1jl3hQWiPY+eiuJCDP8D
	KsF631dCETua5MWA950S2ygdwWMOSRlv/48WI3ABAdy5B
X-Received: by 2002:a05:693c:894b:20b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38ab3243e10mr2869278eec.11.1797828281612;
        Sun, 20 Dec 2026 20:44:41 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm20745270eec.27.2026.12.20.20.44.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:44:41 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+c4bff1ab7d214997@bugs.sh,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH bpf v2] bpf, lsm: Reject sk_storage helpers on untrusted hooks
Date: Sun, 20 Dec 2026 20:40:19 -0800
Message-ID: <20261221044017.2504294-3-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

sk_clone() runs security_sk_alloc() and security_sk_clone() before
clearing newsk->sk_bpf_storage or initializing newsk->sk_refcnt, and
sk_prot_free() runs security_sk_free() after bpf_sk_storage_free().
bpf_lsm_func_proto() exposes bpf_sk_storage_get() and
bpf_sk_storage_delete() to all LSM hooks, and
ARG_PTR_TO_BTF_ID_SOCK_COMMON accepts plain PTR_TO_BTF_ID without
PTR_TRUSTED, so calling them from those hooks hits uninitialized or
freed socket state:

  BUG: KASAN: slab-use-after-free in bpf_sk_storage_get (net/core/bpf_sk_storage.c:244)
  Read of size 8 at addr ffff88800ee8e500 by task python3/127
  Call Trace:
   <IRQ>
   bpf_sk_storage_get (net/core/bpf_sk_storage.c:244)
   bpf_prog_1d4816f59791fee8_check_sk_alloc+0x43/0x60
   bpf_trampoline_6442563747+0x65/0xfd
   security_sk_alloc (security/security.c:4577)
   sk_prot_alloc (net/core/sock.c:2284)
   sk_clone (net/core/sock.c:2517)
   inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
   tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
   ...

Add bpf_lsm_sk_clone_security alongside sk_alloc_security and
sk_free_security in untrusted_lsm_hooks, and reject sk_storage helpers
on untrusted LSM hooks.

Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM programs")
Fixes: c0c852dd1876 ("bpf: Do not mark certain LSM hook arguments as trusted")
Reported-by: <co+c4bff1ab7d214997@bugs.sh>
Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Drop dead prog->aux->dst_prog checks and freplace mention, since
    commit f44d0e6a1d68 ("bpf: Check that an extension fits the hook of
    its target") already disallows freplace on BPF_PROG_TYPE_LSM.
v1: https://lore.kernel.org/bpf/20261219192910.1142731-5-bestswngs@gmail.com/
  - Context from prior netdev discussion:
    https://lore.kernel.org/netdev/20261207171102.3101477-1-bestswngs@gmail.com/

 kernel/bpf/bpf_lsm.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..d02afa7805b1 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -262,8 +262,12 @@ bpf_lsm_func_proto(enum bpf_func_id func_id, const struct bpf_prog *prog)
 		return &bpf_inode_storage_delete_proto;
 #ifdef CONFIG_NET
 	case BPF_FUNC_sk_storage_get:
+		if (!bpf_lsm_is_trusted(prog))
+			return NULL;
 		return &bpf_sk_storage_get_proto;
 	case BPF_FUNC_sk_storage_delete:
+		if (!bpf_lsm_is_trusted(prog))
+			return NULL;
 		return &bpf_sk_storage_delete_proto;
 #endif /* CONFIG_NET */
 	case BPF_FUNC_spin_lock:
@@ -417,6 +421,7 @@ BTF_ID(func, bpf_lsm_namespace_init)
 BTF_ID(func, bpf_lsm_namespace_free)
 #ifdef CONFIG_SECURITY_NETWORK
 BTF_ID(func, bpf_lsm_sk_alloc_security)
+BTF_ID(func, bpf_lsm_sk_clone_security)
 BTF_ID(func, bpf_lsm_sk_free_security)
 #endif /* CONFIG_SECURITY_NETWORK */
 BTF_ID(func, bpf_lsm_task_free)
-- 
2.56.1

