Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595230;
	b=Yo9+qjBw8e2hnOntN7PGwkPfBg3HnMxiv6HYD8qqcd7KrEoI5vbXaEjAZynezV5jcFIZ
	 cRGB8xY6nQV01mWSiSjIIa9QILRpgtgTaSINOF2E6aFy0Jde+QWoDu4X+EAWtyviO5CYo
	 K3uUOwHm9rksTJQ3efQQQYdDjLBd1sdianB0cAAcbGPbRxCDvP5lEBv7+/wjz7Wb+nbny
	 ZqFLJE+4/TWR2XJFM8duNjcmN2B79L16u047BCck+E5cjB9DvArlTXW/9cq9dJu9wRyeB
	 cH4D/VqtTI+UzIo2XJoLUlYb5IEP4FffR14hMUXFGx9PPdNd4NcmmPQv3RlrI5JCpRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnvDig0dM1QComfuK2OvYInYk5xj0Tm4ODFeUP2YM9Y=;
	b=xon7sVuP1FbMWP+LG0RuMi708oPyFFdnL5DqnXFh4VzVA98ZGjxsDDTRvebLg0MO0I/c
	 dVEZwtmPNFOWHfGjQ2QJF/crW8Y7OX8hXmCp/GBOVh+iqsXs30KZA5rdF7EntsUbv5lEU
	 ai2/fL97r6kfNMcCM7HbXZItpUrUBVpWyNzWenoBxrDo+36hdETHL5TX6JW6HKCVdPEky
	 y7Sha9n2OA3B6KfmffUBJKGS3tta9DUcNG7wrIvYqhfUGegrDlOuDehyfFVLNlKXlNP1V
	 FAKJWJM++Y8wzRJiHa78vOp9DAZmBmSazelp9xvftgPTYEeR/O41EWTJvM0tFL+e1OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="saXSz/0S";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A09606A32E
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 12:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A09606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=saXSz/0S
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so2201019eec.1
        for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 04:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595229; x=1798200029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnvDig0dM1QComfuK2OvYInYk5xj0Tm4ODFeUP2YM9Y=;
        b=saXSz/0S+xDy3A8NuC+o9gQgFIqiMAmvdHpDToDTGXHinmiLts4fq+a20207yw3oHc
         bA+o7ZgY3sZ87k1IPqeP2OqRCiza+ozrxVbEin5NREWaEyATUFLZ2NKTOMP2Q4nIBLdA
         RYzIwrvjIeMXF5Mmx5iDUM3fNpyPdbC/uwUA/1pFM1PqfVW8Mlw/xx+H3o82C8gtVU4h
         UtnFjSY2Kub7bl+EYwtuIx9Fsbu31NRn//cGwC+guxIrU6V5p3rvQKGw/8DNr8/A0WGY
         LNrPAr/EidZrx8phYVIAc6NIrnGtcTwu6vAr4UaYrnNchS9Lyu9/EOj23k20sjMtiibc
         bFzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595229; x=1798200029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnvDig0dM1QComfuK2OvYInYk5xj0Tm4ODFeUP2YM9Y=;
        b=I22vIli+KoulqopitbMr8T1+B58OvpNt2HBXE6x9vBdfv/0TanY32+GKvP34Nd3Cp+
         UVcA+HstmBbBM2CVGnSomXsCHCiWYQWo/sqYmeS+Mrowzefm41EcLTrWv05v9LgQSRfA
         NpazkoxenqQADDkicEmelroy4EH6pc/p2fHO53tN0LoViZ9id+Bv2zx7/Y5eyQdYHR4N
         WN/6W8UJvWSs8OL41kazYmMV9B3Z+dDJMbc2LN7uKsod0KSOXU2C0/sFDqWlnVrxCLou
         9m5KPq3mUIqe6+HEbQZSOVID0TVNpN7Vg61uzgUja/i8krCbjk2Fn1GlH51vZG6o0lfV
         ggtQ==
X-Forwarded-Encrypted: i=1; AL+hErG9TV/D2bbgab3d0bURHw4DsUomcvSmqiiVB7sIpBslZQNzsrVN5Gj+ZOWWk3jZYO77bpHhl3fY8gWNvcXTbbwMLbqawEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWFTJmN0hSbJSw0uDXlk/m6za1M4xljfHg7OS+MjzGD+ljetk5
	x+Ez9KE4gJg2WZcM/KqQpodoLRcfcoVOd5vzlyHCEgm7+61a+GFVVrTPRh/gZ4BsYx3N
X-Gm-Gg: AZFdTZfUStcH9dcUJpaxfaVLmdQPjlqNg9eOEV1ylF1yRYb0Ir8J1ZUtr1FO2joZW5F
	qCc1rMhAqUljvs5THWQWQ8rbwpFpRzlCVuMJxQlzUj5MTkkLEZ/rJhtOgiXl8RUO2m4dIy5jDZe
	sYFF5LrR8aYfFegSlIVp8pBjcLR0zIpqVcrJQR9Z/hTEI8oL6O3C8RJPSAdVhJp8pul/x3g/LxS
	Ihpa6twpotKWGmsMwpsbr9eUjTtDtRilrHdiSsfaxmyODm0mhlHCTpeXNheEzwHzFnPk1hhXgoG
	E60Qu0OERJzMjXQnag2wXRy5M8B5ifzdT0gDz5wVNjSj0+o8FzzsrRBv8eDseUE+06+mV710idP
	tFkixS+Nwoax/HpScswx2dqveoNl7/usygGxp3a5rnIGwT1xgi1VqKCffD1FZ9kMA1BUSNz2szI
	jljY7eGdgB4l1dc/8ka9ChWGq321TK/5+2IHl4qOiwPvXLQo8onO9Svexa328uXKF+UJLRQMyjh
	6hu56XYmTIo6awP98f9pUR99/ikhfuYyZmrToyxf9z9OqKCLgEq+frbnBYIJPMUAAcBP+kN8BKL
	yajShF2S/L2MQJ3Da5kULy7f9RKxmgTwBIWf6jOoK29UjgZ2dXeM3KHD/Mvp7s5ZSHDTBAkLehm
	/A7/OtRvfljKZcx5pONAn3bJJU6X3G7F8g9TzHoJb04LOTLdbp24EYZB6vYULP89keGHeLZVzgL
	05Xrqpu1Ki1HZx1Oam17K6PqlTfCTAYHCNN1gkbBb1jXupVMz1vZkg3oNEuQ==
X-Received: by 2002:a05:7300:cb82:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a84d788c6mr2279518eec.16.1797595228359;
        Fri, 18 Dec 2026 04:00:28 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.00.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:00:28 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 2/6] security: kap: add the LSM ID and internal headers
Date: Fri, 18 Dec 2026 17:29:43 +0530
Message-ID: <20261218115947.11385-3-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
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

Reserve an LSM ID for KAP and add the declarations its files share.

The ID is the next free value in the target tree. It is provisional
and is for the LSM maintainers to confirm.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 include/linux/kap.h      |  16 ++++
 include/uapi/linux/lsm.h |   1 +
 security/kap/kap.h       | 160 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 177 insertions(+)
 create mode 100644 include/linux/kap.h
 create mode 100644 security/kap/kap.h

diff --git a/include/linux/kap.h b/include/linux/kap.h
new file mode 100644
index 000000000..8d11d20d8
--- /dev/null
+++ b/include/linux/kap.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_KAP_H
+#define _LINUX_KAP_H
+
+#include <linux/types.h>
+
+#ifdef CONFIG_SECURITY_KAP
+int kap_check_namespace_flags(unsigned long flags, const char *operation);
+#else
+static inline int kap_check_namespace_flags(unsigned long flags, const char *operation)
+{
+	return 0;
+}
+#endif
+
+#endif /* _LINUX_KAP_H */
diff --git a/include/uapi/linux/lsm.h b/include/uapi/linux/lsm.h
index 938593dfd..7cb3d64e5 100644
--- a/include/uapi/linux/lsm.h
+++ b/include/uapi/linux/lsm.h
@@ -65,6 +65,7 @@ struct lsm_ctx {
 #define LSM_ID_IMA		111
 #define LSM_ID_EVM		112
 #define LSM_ID_IPE		113
+#define LSM_ID_KAP		114
 
 /*
  * LSM_ATTR_XXX definitions identify different LSM attributes
diff --git a/security/kap/kap.h b/security/kap/kap.h
new file mode 100644
index 000000000..bb71b1061
--- /dev/null
+++ b/security/kap/kap.h
@@ -0,0 +1,160 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _SECURITY_KAP_H
+#define _SECURITY_KAP_H
+
+#include <linux/list.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+#define KAP_TASK_IGROUP_NAME_LEN 64
+
+struct dentry;
+struct task_struct;
+
+enum kap_hook_kind {
+	KAP_HOOK_EXEC,
+	KAP_HOOK_FILE,
+	KAP_HOOK_SOCKET_CONNECT,
+	KAP_HOOK_CRED,
+	KAP_HOOK_IPC,
+	KAP_HOOK_NAMESPACE,
+	KAP_HOOK_DESCRIPTOR,
+	KAP_HOOK_BPF,
+	KAP_HOOK_PTRACE,
+	KAP_HOOK_PROCFS,
+	KAP_HOOK_EXECMEM,
+	KAP_HOOK_IO_URING,
+	KAP_HOOK_LAST = KAP_HOOK_IO_URING,
+};
+
+struct kap_task_state {
+	bool active;
+	u64 epoch;
+	char igroup_name[KAP_TASK_IGROUP_NAME_LEN];
+};
+
+struct kap_task_state *kap_task_state(struct task_struct *task);
+bool kap_fail_closed_kind(enum kap_hook_kind kind);
+int kap_check_current_target_why(enum kap_hook_kind kind, const char *target,
+				 const char **why);
+int kap_check_current_emit(enum kap_hook_kind kind, const void *object,
+			   const char *deny_reason, const char *allow_reason);
+int kap_check_current_target_emit(enum kap_hook_kind kind, const char *target,
+				  const char *deny_reason, const char *allow_reason);
+void kap_emit_current_event_target(enum kap_hook_kind kind, int decision,
+				   const char *reason, const char *target);
+
+/* Shared between the policy engine (igroup.c) and the control plane (kapfs.c). */
+#define KAP_MAX_NAME_LEN 63
+#define KAP_MAX_ROOT_LEN 64
+#define KAP_MAX_PREDICATE_BYTES 65536
+#define KAP_MAX_EVENTS_BYTES 65536
+/* The install document is the authority plus a few short header lines. */
+#define KAP_MAX_INSTALL_BYTES (KAP_MAX_PREDICATE_BYTES + 1024)
+
+enum kap_file_kind {
+	KAP_FILE_PROCS,
+	KAP_FILE_IGFD,
+	KAP_FILE_LINEAGE_ROOT,
+	KAP_FILE_AUTHORITY_EPOCH,
+	KAP_FILE_AUTHORITY,
+	KAP_FILE_TRANSITION,
+	KAP_FILE_MODE,
+	KAP_FILE_EVENTS,
+	KAP_FILE_EXPIRES_AT,
+	KAP_FILE_INSTALL,
+	KAP_FILE_COUNT,
+	/* Filesystem-wide, not created per igroup, so it sits past the count. */
+	KAP_FILE_DEFAULT = KAP_FILE_COUNT,
+};
+
+struct kap_igroup;
+
+struct kap_file_ctx {
+	enum kap_file_kind kind;
+	struct kap_igroup *igroup;
+};
+
+struct kap_bound_pid {
+	pid_t pid;
+	struct list_head node;
+};
+
+/*
+ * Predicates are compiled once at install, so a decision only walks an array.
+ * Patterns are interned into one pool and referenced by offset, so the whole
+ * thing is a flat allocation and a decision allocates nothing.
+ *
+ * The pool is sized to the authority document itself, so any document that is
+ * accepted can be compiled: a pattern costs strlen + 1 here and at least
+ * strlen + 2 in the document because of its surrounding quotes. Each set's
+ * patterns are laid out contiguously and walked by length, so there is no
+ * per-set entry limit either.
+ */
+struct kap_pattern_set {
+	u32 offset;
+	u32 count;
+};
+
+struct kap_compiled_authority {
+	char pool[KAP_MAX_PREDICATE_BYTES];
+	u32 pool_used;
+	struct kap_pattern_set allow[KAP_HOOK_LAST + 1];
+	struct kap_pattern_set deny[KAP_HOOK_LAST + 1];
+};
+
+struct kap_igroup {
+	char name[KAP_MAX_NAME_LEN + 1];
+	u64 epoch;
+	bool revoked;
+	bool has_sequence;
+	u64 last_sequence;
+	char lineage_root[KAP_MAX_ROOT_LEN + 1];
+	char authority[KAP_MAX_PREDICATE_BYTES];
+	size_t authority_len;
+	/* Expiry in Unix seconds, 0 for none. */
+	u64 expires_at;
+	/* Swapped wholesale on a successful install; NULL until the first one. */
+	struct kap_compiled_authority *compiled;
+	char events[KAP_MAX_EVENTS_BYTES];
+	size_t events_len;
+	struct kap_file_ctx files[KAP_FILE_COUNT];
+	struct list_head pids;
+	struct list_head node;
+	struct dentry *dentry;
+};
+
+struct kap_install_request {
+	char lineage_root[KAP_MAX_ROOT_LEN + 1];
+	u64 epoch;
+	u64 expires_at;
+	u64 sequence;
+	/* Points into the caller's buffer, which outlives this request. */
+	const char *authority;
+	bool have_root;
+	bool have_epoch;
+	bool have_expires_at;
+	bool have_transition;
+	bool have_authority;
+};
+
+extern struct list_head kap_igroups;
+extern spinlock_t kap_lock;
+extern bool kap_lsm_active;
+extern bool kap_ready;
+extern bool kap_default_closed;
+
+struct kap_igroup *kap_find_igroup_locked(const char *name);
+int kap_bind_pid_locked(struct kap_igroup *igroup, pid_t pid,
+			struct kap_bound_pid **entry);
+int kap_parse_transition_sequence(const char *payload, u64 *sequence);
+int kap_install_parse(char *payload, struct kap_install_request *req);
+int kap_authority_prepare(const char *doc, struct kap_compiled_authority **out);
+int kap_install_locked(struct kap_igroup *igroup,
+		       const struct kap_install_request *req,
+		       struct kap_compiled_authority **compiled);
+void kap_trim_newline(char *value);
+bool kap_valid_lineage_root(const char *value);
+int kap_securityfs_init(void);
+
+#endif /* _SECURITY_KAP_H */
-- 
2.43.0

