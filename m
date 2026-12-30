Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638076;
	b=2u3qUdrpSCSGJdMY8O0l17FFX5aWvajVqS3q0aX8FXoEsbAFKi+XPpUPvpEG/Mom0yxu
	 pFo1Ifa2/dFGfrNmgtCu1CgvlMaO7mmFdctlxRLy68NhGdx5il7fX7NahD6HRJK1Jk+Mo
	 aBZRtEHgnfwVgk6le/i1V9F7uIjnw6FfW5oH/M2zLvvWaJC/9h2KyN+OaLqXPxjPpXzSd
	 xJn9unXPCJ9cHPtgXw8y49z9itgob1EzrAxZX8m/ZEq9qYoVCzCWnK9I7ZzAdmyq86r/r
	 93/rPVejjgL7oG0ntXiYKE93/oKvW4uE+qOy9fkmej7YVtlxjuBh5wUnswtoE5jy98g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kufbXot+/hvp1CYWndwAJKAMWJUhZ9NjPtEFWyl9qFw=;
	b=0eLjK+1hIbL0RuLxz0VUy0lRVSmxBvQ6BWIAQYkj7sCdk83DZKwJLvb+s7oIFRNAcP1v
	 dUSZ2pO/iKbXyPVtMsISMW6loKcZ9FEzUg5zXYIzNj1dmLKyqqltdQzD/uUr2LZO+b6gw
	 nx57lI2gdrbYuOebok3Lsi0IhvlZPWUnZuOFU16VGU2fhmnDdVhKFDry62unw+CYn7GYY
	 nPdfX6LhyyPfBeaxy1/ddabPZGJWmIflkcc8owwFRwteXo+LnQqme0mEEnPsu4ooGHYoS
	 kRBzBkTNEzLvp+81w/5N2DQvgcciO0/uxRAmCtvttdE2SxAZEI7oVSv70A/GsMYuTlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzwDOBK5;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1644C606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 13:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1644C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzwDOBK5
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so5110854a91.1
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 05:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798638075; x=1799242875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kufbXot+/hvp1CYWndwAJKAMWJUhZ9NjPtEFWyl9qFw=;
        b=mzwDOBK5TO/cYBJmRaQUHxx0UwYMduLCgZgeh7yIYY4InEmiTolcQB/4tePvvoP1KP
         LELrMqHGmq7JyL3PDE1x9NXyjW+DxLKiJl63gjjzwrzsL2OqO+omodhlszh5gI8y8xT0
         KADk0haY9ZJu16SQGkCqd52ybRuHvTm0QKmgSHGw3U7fS4iSZ0N06GyzaTbTcACT2jWj
         hIHOYvgAQ+xOpfJ1fWK5YkJFLFz3C5GPq4zIk2mq9RCtPCCK4+2yhF+JCYKJzXMh+hc7
         Bi8OHlvsUdyRTxrTUQStugzEVbnxt2erOM14NhPsxdAm8RAzoiMyir46k0O1shDT+Lic
         d+FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798638075; x=1799242875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kufbXot+/hvp1CYWndwAJKAMWJUhZ9NjPtEFWyl9qFw=;
        b=YXlxnVI5znLhknXN+yNy4Mv8AmjwhQGBP/W7aHUHj/0k8Z0bTjrgn5dGWwY3WCkbJ+
         nnj+RHR7u1F+BklacXxh3gqXozZvLbEJ3wUe6gLDL91SupY/rj9t30xjwSfREvKSCESU
         9+rGeGAZIMQnjQXPorYVfrr42GmnSW6X5v+Fa4UY1cXX7okSIzZ7BF1VpV2IbDcRpQZt
         W/1/M0ROkh7uCUUMI4HsWzjzzJHT1SlNuy8EUq59/UnbrjrIdt9la1ODnqjm5GN+DBYo
         LfUDOb2IsrRi4qGWxx7X1vFZy9ipRfcp5/R4GIgYmFLPNERZYpyKGER1c0shcL9hRD9B
         /4JA==
X-Forwarded-Encrypted: i=1; AL+hErES9Y2dTPRRFaN2wrj11pAQNw803ZrRVrs7G57FxizzV4p1paGoBoR/j4QXXh0twEjE/eRvi1LnI8dBDhFtnM81sKmu1Hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqdEZSLyiUk8jCtdBNmXYWqyixNCgM0GAcYT+x0tmQSF4cePjj
	1mIsEIynVCDxV95EPyyTYnzR3qgH1XCZbDoQrryJKTtx7wI68gS7KwaK
X-Gm-Gg: AZFdTZfDuX5VLGUgmHum0Ua8bLUtZNWdD8nWnEhN7kUVAxJmHt+LGmvhOhDWVS2Owj8
	iu2v1jKm4IOMQUkUeW/KSQMlggYKHzP8x9mGLsSGn8gHHfnMJJn5evcqYCyrxgYZN/1bpQo0ALv
	CKFdG75Z6V5L2VU4h3zVeQq6+/hIBySaefGJv5SLMqkxgO49gm7IHKLfD5Rr2bAapD3F/aJUTuP
	0j0HNoMbIJGx9qPh5kHQxi95x0t64woVUzSEpFNbjW9nguvkMgcaTLsDQbQ1R1PuR76YXQ93ZZ2
	x8AK2MxA8Y34bTsrPQUwPE+jpkzjgzP24GjJO4JrdU10+X9JdOhYaBrX7oGTxyrKPXHOMzZF6n1
	Tmf1D7Qs2y8jWJixf2eDMBOjDT+8/Lbuy0dNpaigT7nOFz62XnMsFrzRww2V9xeho1OQ9pqpU2M
	nAcIJse+GjPBki3v1U5rXix7bPYRx63lpYz/w5CFaHGBVVAMkeSbeSAMhd1Cszxr28MY/LnyFMB
	5Q187zXPMQkCEnTc+Qufw6dD5Hs0s8rW4GJavF+GuPtCgl1WN/DDpEBYukYLiF5MFyh1LL3smt4
	iXjDFPlCxGWT3elsdtRHMHlLw37DpKDeMZ/Kf3iHqEjnPHgUXJjNQ5W8Lsc=
X-Received: by 2002:a17:90b:4c10:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3bbbb8e2bf4mr20103662a91.66.1798638075218;
        Wed, 30 Dec 2026 05:41:15 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm31810642a91.15.2026.12.30.05.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:41:14 -0800 (PST)
From: l1za0.sec@gmail.com
To: john.johansen@canonical.com
Cc: georgia.garcia@canonical.com,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] apparmor: release replaced peer_lastupdate labels
Date: Wed, 30 Dec 2026 21:41:02 +0800
Message-Id: <20261230134102.113967-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

peer_lastupdate owns a label reference. Both replacement paths take
a new reference but lose the old one. Save and release the previous
label under the socket lock when publishing the replacement.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 6d25e7b47616 ("apparmor: fix refcount leak when updating the sk_ctx")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
Testing:
Validated on Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU TCG x86_64 guest
(q35, 1 GiB, 2 vCPUs, no disk or network device). The kernel configuration
enables AppArmor, SECURITYFS, KPROBES, KPROBE_EVENTS, KALLSYMS_ALL, DEBUG_FS,
TRACING, FTRACE, FUNCTION_TRACER, DYNAMIC_FTRACE and DEVTMPFS. No KASAN,
KCSAN, lockdep or panic_on_warn is enabled.

The reproducer uses observational kprobes only. It stacks ap_p0 on ap_base,
creates one AF_UNIX stream socketpair, and has a child switch to fresh
ap_p1..ap_p6 profiles while the parent switches to fresh ap_p7..ap_p12
profiles before each read. The changing reader label defeats the cached
file and unix revalidation shortcuts, so update_sk_ctx() is reached on each
round. After the confined worker exits and closes the socket, a second,
changed revision of the same policy is loaded. This marks the old labels
stale, removes them from the label set and redirects their proxies. The
trace snapshots the aa_label_alloc() return addresses still allocated at
that point, then matches kfree() arguments after the refresh and an RCU wait.

Five fresh baseline boots: each has 13 old labels active at the refresh
snapshot, with 10 still allocated after the refresh. Ten fresh boots with
this patch: each has the same 13 old labels at the snapshot and 0 remaining
afterwards (all 13 are observed freed). Every run reaches aa_unix_file_perm()
14 times; the six profile changes, six writes and six reads all succeed.
All 15 runs exit QEMU with status 0 and contain no BUG, WARNING, Oops,
panic or call trace. Summary: before, 5/5 runs leave 10 old labels
unreclaimed; after, 0/10 runs leave any.

This is an instrumented-fault result based on label reclamation after all
legitimate task, socket and file references are gone; it is not a native
crash or a sanitizer report. The fixed sequence exercises the old == plabel
replacement branch; the old-is-a-subset branch was not reached by this
reproducer.

 security/apparmor/af_unix.c | 6 ++++--
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/security/apparmor/af_unix.c b/security/apparmor/af_unix.c
--- a/security/apparmor/af_unix.c
+++ b/security/apparmor/af_unix.c
@@ -652,7 +652,7 @@
 static void update_sk_ctx(struct sock *sk, struct aa_label *label,
 			  struct aa_label *plabel)
 {
-	struct aa_label *l, *old;
+	struct aa_label *l, *old, *old_lu;
 	struct aa_sk_ctx *ctx = aa_sock(sk);
 	bool update_sk;
 
@@ -679,12 +679,16 @@
 	if (plabel && rcu_access_pointer(ctx->peer_lastupdate) != plabel) {
 		old = rcu_dereference_protected(ctx->peer, lockdep_is_held(&unix_sk(sk)->lock));
 
+		old_lu = rcu_dereference_protected(ctx->peer_lastupdate,
+						   lockdep_is_held(&unix_sk(sk)->lock));
 		if (old == plabel) {
 			rcu_assign_pointer(ctx->peer_lastupdate,
 					   aa_get_label(plabel));
+			aa_put_label(old_lu);
 		} else if (!old || aa_label_is_subset(plabel, old)) {
 			rcu_assign_pointer(ctx->peer_lastupdate,
 					   aa_get_label(plabel));
+			aa_put_label(old_lu);
 			rcu_assign_pointer(ctx->peer, aa_get_label(plabel));
 			aa_put_label(old);
 		} /* else race or a subset - don't update */

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

===== af_unix_ref_probe.c =====

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/mman.h>
#include <sys/reboot.h>
#include <sys/socket.h>
#include <sys/stat.h>
#ifdef DIAG_MODULE
#include <sys/syscall.h>
#endif
#include <sys/types.h>
#include <sys/utsname.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#ifndef N_PROFILES
#define N_PROFILES 6
#endif
#ifndef CLEANUP_SECONDS
#define CLEANUP_SECONDS 3
#endif
#define TRACE_ROOT "/sys/kernel/tracing"
#define AA_ROOT "/sys/kernel/security/apparmor"

static int marker_fd = -1;

static void say(const char *format, ...)
{
	char buffer[16384];
	va_list args;
	int length;

	va_start(args, format);
	length = vsnprintf(buffer, sizeof(buffer), format, args);
	va_end(args);
	if (length > 0) {
		if (length >= (int)sizeof(buffer))
			length = sizeof(buffer) - 1;
		(void)write(STDOUT_FILENO, buffer, (size_t)length);
	}
}

static void marker(const char *format, ...)
{
	char buffer[512];
	va_list args;
	int length;

	va_start(args, format);
	length = vsnprintf(buffer, sizeof(buffer), format, args);
	va_end(args);
	if (length > 0 && marker_fd >= 0)
		(void)write(marker_fd, buffer, (size_t)length);
}

static int write_all(int fd, const void *data, size_t size)
{
	const char *p = data;

	while (size) {
		ssize_t n = write(fd, p, size);

		if (n < 0) {
			if (errno == EINTR)
				continue;
			return -1;
		}
		p += n;
		size -= (size_t)n;
	}
	return 0;
}

static int write_file(const char *path, const void *data, size_t size,
		      int truncate)
{
	int flags = O_WRONLY | O_CLOEXEC;
	int fd;
	int rc;
	int saved;

	if (truncate)
		flags |= O_TRUNC;
	fd = open(path, flags);
	if (fd < 0)
		return -1;
	rc = write_all(fd, data, size);
	saved = errno;
	close(fd);
	errno = saved;
	return rc;
}

static int write_text(const char *path, const char *text, int truncate)
{
	return write_file(path, text, strlen(text), truncate);
}

static int append_text(const char *path, const char *text)
{
	int fd = open(path, O_WRONLY | O_APPEND | O_CLOEXEC);
	int rc;

	if (fd < 0)
		return -1;
	rc = write_all(fd, text, strlen(text));
	close(fd);
	return rc;
}

static int read_label(char *out, size_t size)
{
	int fd = open("/proc/self/attr/current", O_RDONLY | O_CLOEXEC);
	ssize_t n;

	if (fd < 0)
		return -1;
	n = read(fd, out, size - 1);
	close(fd);
	if (n < 0)
		return -1;
	out[n] = '\0';
	while (n > 0 && (out[n - 1] == '\n' || out[n - 1] == '\0'))
		out[--n] = '\0';
	return 0;
}

static int set_self_label(const char *command, const char *name)
{
	char buffer[256];
	size_t length;

	length = (size_t)snprintf(buffer, sizeof(buffer), "%s %s", command, name);
	if (length + 1 > sizeof(buffer))
		return -1;
	/* The procattr interface requires a terminating NUL. */
	return write_file("/proc/self/attr/current", buffer, length + 1, 0);
}

static int load_file(const char *path, unsigned char **out, size_t *out_size)
{
	struct stat st;
	int fd = open(path, O_RDONLY | O_CLOEXEC);
	unsigned char *data;
	ssize_t got;
	size_t offset = 0;

	if (fd < 0)
		return -1;
	if (fstat(fd, &st) < 0 || st.st_size <= 0 || st.st_size > 4 * 1024 * 1024) {
		close(fd);
		errno = EFBIG;
		return -1;
	}
	data = malloc((size_t)st.st_size);
	if (!data) {
		close(fd);
		return -1;
	}
	while (offset < (size_t)st.st_size) {
		got = read(fd, data + offset, (size_t)st.st_size - offset);
		if (got <= 0) {
			free(data);
			close(fd);
			return -1;
		}
		offset += (size_t)got;
	}
	close(fd);
	*out = data;
	*out_size = offset;
	return 0;
}

static int enable_event(const char *name)
{
	char path[256];

	snprintf(path, sizeof(path), "%s/events/kprobes/%s/enable",
		 TRACE_ROOT, name);
	return write_text(path, "1", 0);
}

static int setup_trace(void)
{
	int failed = 0;

	if (write_text(TRACE_ROOT "/tracing_on", "0", 0) < 0) {
		say("IP_KPROBE_STEP=tracing_off errno=%d\n", errno);
		return -1;
	}
	if (write_text(TRACE_ROOT "/trace", "", 1) < 0) {
		say("IP_KPROBE_STEP=trace_clear errno=%d\n", errno);
		return -1;
	}
	if (write_text(TRACE_ROOT "/kprobe_events", "", 1) < 0) {
		say("IP_KPROBE_STEP=kprobe_clear errno=%d\n", errno);
		return -1;
	}
	if (write_text(TRACE_ROOT "/buffer_size_kb", "32768", 0) < 0) {
		say("IP_KPROBE_STEP=buffer_size errno=%d\n", errno);
		failed++;
	}

	if (append_text(TRACE_ROOT "/kprobe_events",
			"r:leak_label_alloc aa_label_alloc ret=$retval\n") < 0) {
		say("IP_KPROBE_STEP=add_alloc errno=%d\n", errno);
		failed++;
	}
	if (append_text(TRACE_ROOT "/kprobe_events",
			"p:leak_label_free aa_label_free ptr=$arg1\n") < 0) {
		say("IP_KPROBE_STEP=add_free errno=%d\n", errno);
		failed++;
	}
	if (append_text(TRACE_ROOT "/kprobe_events",
			"p:leak_label_kref aa_label_kref ref=$arg1\n") < 0) {
		say("IP_KPROBE_STEP=add_kref errno=%d\n", errno);
		failed++;
	}
	if (append_text(TRACE_ROOT "/kprobe_events",
			"p:leak_unix_file_perm aa_unix_file_perm sk=$arg1 label=$arg2\n") < 0) {
		say("IP_KPROBE_STEP=add_unix_file_perm errno=%d\n", errno);
		failed++;
	}
	if (append_text(TRACE_ROOT "/kprobe_events",
			"p:leak_kfree kfree ptr=$arg1\n") < 0) {
		say("IP_KPROBE_STEP=add_kfree errno=%d\n", errno);
		failed++;
	}
	if (failed)
		return -1;

	if (enable_event("leak_label_alloc") < 0 ||
	    enable_event("leak_label_free") < 0 ||
	    enable_event("leak_label_kref") < 0 ||
	    enable_event("leak_unix_file_perm") < 0 ||
	    enable_event("leak_kfree") < 0)
		return -1;
	if (write_text(TRACE_ROOT "/tracing_on", "1", 0) < 0)
		return -1;
	return 0;
}

struct ptr_set {
	uint64_t *items;
	size_t count;
	size_t capacity;
};

static int set_find(const struct ptr_set *set, uint64_t ptr)
{
	size_t i;

	for (i = 0; i < set->count; i++) {
		if (set->items[i] == ptr)
			return (int)i;
	}
	return -1;
}

static int set_add(struct ptr_set *set, uint64_t ptr)
{
	if (set_find(set, ptr) >= 0)
		return 0;
	if (set->count == set->capacity) {
		size_t capacity = set->capacity ? set->capacity * 2 : 64;
		uint64_t *items = realloc(set->items, capacity * sizeof(*items));

		if (!items)
			return -1;
		set->items = items;
		set->capacity = capacity;
	}
	set->items[set->count++] = ptr;
	return 0;
}

static int set_remove(struct ptr_set *set, uint64_t ptr)
{
	int index = set_find(set, ptr);

	if (index < 0)
		return 0;
	set->items[index] = set->items[--set->count];
	return 1;
}

static char *read_trace(size_t *out_size)
{
	int fd = open(TRACE_ROOT "/trace", O_RDONLY | O_CLOEXEC);
	size_t capacity = 65536;
	size_t used = 0;
	char *buffer;

	if (fd < 0)
		return NULL;
	buffer = malloc(capacity);
	if (!buffer) {
		close(fd);
		return NULL;
	}
	for (;;) {
		ssize_t n;

		if (used + 4096 > capacity) {
			char *grown;

			capacity *= 2;
			if (capacity > 64 * 1024 * 1024) {
				free(buffer);
				close(fd);
				errno = EFBIG;
				return NULL;
			}
			grown = realloc(buffer, capacity);
			if (!grown) {
				free(buffer);
				close(fd);
				return NULL;
			}
			buffer = grown;
		}
		n = read(fd, buffer + used, capacity - used - 1);
		if (n < 0) {
			if (errno == EINTR)
				continue;
			free(buffer);
			close(fd);
			return NULL;
		}
		if (n == 0)
			break;
		used += (size_t)n;
	}
	close(fd);
	buffer[used] = '\0';
	*out_size = used;
	return buffer;
}

static void say_file(const char *path, const char *prefix)
{
	int fd = open(path, O_RDONLY | O_CLOEXEC);
	char buffer[4096];
	ssize_t n;

	if (fd < 0) {
		say("%sOPEN_ERRNO=%d\n", prefix, errno);
		return;
	}
	while ((n = read(fd, buffer, sizeof(buffer) - 1)) > 0) {
		buffer[n] = '\0';
		say("%s%s", prefix, buffer);
	}
	close(fd);
}

static void analyze_trace(char *trace)
{
	struct ptr_set active = { 0 };
	struct ptr_set before_refresh = { 0 };
	unsigned long long kref_events = 0;
	unsigned long long unix_file_perm_events = 0;
	unsigned long long kfree_events = 0;
	unsigned long long kfree_tracked = 0;
	unsigned long long alloc_events = 0;
	size_t pre_refresh_active = 0;
	char *line;
	char *save = NULL;
	int refresh_seen = 0;

	for (line = strtok_r(trace, "\n", &save); line;
	     line = strtok_r(NULL, "\n", &save)) {
		char *field;
		uint64_t ptr;

		if (strstr(line, "tracing_mark_write:")) {
			say("IP_TRACE_LINE %s\n", line);
			if (!refresh_seen &&
			    strstr(line, "PHASE_POLICY_REFRESH_BEGIN")) {
				pre_refresh_active = active.count;
				for (size_t i = 0; i < active.count; i++) {
					if (set_add(&before_refresh,
						    active.items[i]) < 0) {
						say("IP_ANALYSIS_ERROR=ENOMEM\n");
						exit(1);
					}
				}
				refresh_seen = 1;
			}
			continue;
		}
		if (strstr(line, "leak_label_alloc:")) {
			field = strstr(line, "ret=");
			if (!field)
				continue;
			ptr = strtoull(field + 4, NULL, 16);
			if (!ptr)
				continue;
			say("IP_TRACE_LINE %s\n", line);
			if (set_add(&active, ptr) < 0) {
				say("IP_ANALYSIS_ERROR=ENOMEM\n");
				exit(1);
			}
			alloc_events++;
		} else if (strstr(line, "leak_kfree:")) {
			int was_active;

			field = strstr(line, "ptr=");
			if (!field)
				continue;
			ptr = strtoull(field + 4, NULL, 16);
			kfree_events++;
			was_active = set_remove(&active, ptr);
			if (refresh_seen)
				set_remove(&before_refresh, ptr);
			if (was_active) {
				kfree_tracked++;
				say("IP_TRACE_LINE %s\n", line);
			}
		} else if (strstr(line, "leak_label_free:")) {
			say("IP_TRACE_LINE %s\n", line);
		} else if (strstr(line, "leak_label_kref:")) {
			say("IP_TRACE_LINE %s\n", line);
			kref_events++;
		} else if (strstr(line, "leak_unix_file_perm:")) {
			say("IP_TRACE_LINE %s\n", line);
			unix_file_perm_events++;
		}
	}
	say("IP_TRACE_ALLOC_EVENTS=%llu\n", alloc_events);
	say("IP_TRACE_PRE_REFRESH_ACTIVE=%zu\n", pre_refresh_active);
	say("IP_TRACE_PRE_REFRESH_LEAKED=%zu\n", before_refresh.count);
	say("IP_TRACE_LIVE_LABELS=%zu\n", active.count);
	say("IP_TRACE_KFREE_EVENTS=%llu\n", kfree_events);
	say("IP_TRACE_KFREE_TRACKED=%llu\n", kfree_tracked);
	say("IP_TRACE_KREF_EVENTS=%llu\n", kref_events);
	say("IP_TRACE_UNIX_FILE_PERM_EVENTS=%llu\n", unix_file_perm_events);
	say("IP_TRACE_SNAPSHOT_SEEN=%d\n", refresh_seen);
	for (size_t i = 0; i < before_refresh.count; i++)
		say("IP_PRE_REFRESH_LEAKED_LABEL_%zu=0x%llx\n", i,
		    (unsigned long long)before_refresh.items[i]);
	free(active.items);
	free(before_refresh.items);
}

static void power_off(void)
{
	fflush(NULL);
	sync();
	(void)reboot(RB_POWER_OFF);
	for (;;)
		pause();
}

struct worker_result {
	int errors;
	int changes_ok;
	int writes_ok;
	int reads_ok;
	int child_status;
};

static void run_workload(struct worker_result *res)
{
	char label[512];
	char cached_label[2 * N_PROFILES + 1][512];
	char byte;
	int sockpair[2];
	int cmdpipe[2];
	int ackpipe[2];
	int status = 0;
	int writes_ok = 0;
	int reads_ok = 0;
	pid_t child;

	marker("PHASE_WORKER_BASE");
	if (set_self_label("changeprofile", "ap_base") < 0) {
		say("IP_CHANGE_BASE_ERRNO=%d\n", errno);
		res->errors++;
		return;
	}
	if (read_label(label, sizeof(label)) == 0)
		say("IP_BASE_LABEL=%s\n", label);
	if (set_self_label("stack", "ap_p0") < 0) {
		say("IP_STACK_P0_ERRNO=%d\n", errno);
		res->errors++;
		return;
	}
	if (read_label(label, sizeof(label)) == 0)
		say("IP_COMPOUND_LABEL=%s\n", label);
	else
		say("IP_COMPOUND_LABEL_ERRNO=%d\n", errno);

	if (socketpair(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0, sockpair) < 0) {
		say("IP_SOCKETPAIR_ERRNO=%d\n", errno);
		res->errors++;
		return;
	}
	if (pipe2(cmdpipe, O_CLOEXEC) < 0 || pipe2(ackpipe, O_CLOEXEC) < 0) {
		say("IP_PIPE_ERRNO=%d\n", errno);
		res->errors++;
		return;
	}
	child = fork();
	if (child < 0) {
		say("IP_FORK_ERRNO=%d\n", errno);
		res->errors++;
		return;
	}
	if (child == 0) {
		char command[32];

		close(sockpair[0]);
		close(cmdpipe[1]);
		close(ackpipe[0]);
		for (int i = 1; i <= N_PROFILES; i++) {
			if (read(cmdpipe[0], &byte, 1) != 1)
				_exit(20);
			snprintf(command, sizeof(command), "ap_p%d", i);
			marker("PHASE_CHILD_CHANGE_%d", i);
			if (set_self_label("changeprofile", command) < 0)
				_exit(30);
			if (read_label(cached_label[i], sizeof(cached_label[i])) == 0)
				say("IP_CHILD_LABEL_%d=%s\n", i, cached_label[i]);
			marker("PHASE_CHILD_WRITE_%d", i);
			if (write(sockpair[1], "x", 1) != 1)
				_exit(40);
			marker("PHASE_CHILD_WROTE_%d", i);
			if (write(ackpipe[1], "y", 1) != 1)
				_exit(50);
		}
		close(sockpair[1]);
		_exit(0);
	}
	close(sockpair[1]);
	close(cmdpipe[0]);
	close(ackpipe[1]);

	for (int i = 1; i <= N_PROFILES; i++) {
		if (write(cmdpipe[1], "c", 1) != 1 ||
		    read(ackpipe[0], &byte, 1) != 1) {
			say("IP_PIPE_IO_ERRNO=%d\n", errno);
			res->errors++;
			break;
		}
		writes_ok++;
		{
			char parent_profile[32];

			snprintf(parent_profile, sizeof(parent_profile), "ap_p%d",
				 N_PROFILES + i);
			marker("PHASE_PARENT_CHANGE_%d", i);
			if (set_self_label("changeprofile", parent_profile) < 0) {
				say("IP_PARENT_CHANGE_%d_ERRNO=%d\n", i, errno);
				res->errors++;
				break;
			}
			if (read_label(cached_label[N_PROFILES + i],
				       sizeof(cached_label[N_PROFILES + i])) == 0)
				say("IP_PARENT_LABEL_%d=%s\n", i,
				    cached_label[N_PROFILES + i]);
		}
		marker("PHASE_PARENT_READ_%d_BEGIN", i);
		if (read(sockpair[0], &byte, 1) != 1) {
			say("IP_PARENT_READ_ERRNO=%d\n", errno);
			res->errors++;
			break;
		}
		reads_ok++;
		marker("PHASE_PARENT_READ_%d_END", i);
	}
	close(cmdpipe[1]);
	close(ackpipe[0]);
	close(sockpair[0]);
	if (waitpid(child, &status, 0) < 0) {
		say("IP_WAIT_ERRNO=%d\n", errno);
		res->errors++;
	}
	if (WIFEXITED(status) && WEXITSTATUS(status) != 0)
		say("IP_CHILD_EXIT=%d\n", WEXITSTATUS(status));

	res->writes_ok = writes_ok;
	res->reads_ok = reads_ok;
	res->child_status = status;
	res->changes_ok = WIFEXITED(status) && WEXITSTATUS(status) == 0 ?
			  writes_ok : 0;
	marker("PHASE_WORKER_LEAVE_FINAL");
	if (set_self_label("changeprofile", "ap_base") < 0) {
		say("IP_LEAVE_FINAL_ERRNO=%d\n", errno);
		res->errors++;
	} else if (read_label(label, sizeof(label)) == 0) {
		say("IP_FINAL_LABEL=%s\n", label);
	}
	marker("PHASE_WORKER_EXIT");
}

int main(void)
{
	struct utsname uts;
	unsigned char *policy = NULL;
	size_t policy_size = 0;
	char label[512];
	struct worker_result *res = NULL;
	int errors = 0;
	int wstatus = 0;
	int worker_exit = -1;
	pid_t worker;

	setvbuf(stdout, NULL, _IONBF, 0);
	say("IP_PROBE_BEGIN\n");
	if (uname(&uts) == 0)
		say("IP_KERNEL=%s %s %s %s\n", uts.sysname, uts.release,
		    uts.version, uts.machine);

	(void)mkdir("/proc", 0755);
	(void)mkdir("/sys", 0755);
	(void)mkdir("/dev", 0755);
	(void)mkdir("/sys/kernel", 0755);
	(void)mkdir("/sys/kernel/security", 0755);
	(void)mkdir("/sys/kernel/tracing", 0755);
	if (mount("proc", "/proc", "proc", 0, NULL) < 0 && errno != EBUSY)
		say("IP_MOUNT_PROC_ERRNO=%d\n", errno);
	if (mount("sysfs", "/sys", "sysfs", 0, NULL) < 0 && errno != EBUSY)
		say("IP_MOUNT_SYSFS_ERRNO=%d\n", errno);
	if (mount("devtmpfs", "/dev", "devtmpfs", 0, NULL) < 0 && errno != EBUSY)
		say("IP_MOUNT_DEVTMPFS_ERRNO=%d\n", errno);
	if (mount("securityfs", "/sys/kernel/security", "securityfs", 0, NULL) < 0 &&
	    errno != EBUSY) {
		say("IP_MOUNT_SECURITYFS_ERRNO=%d\n", errno);
		errors++;
	}
	if (mount("tracefs", TRACE_ROOT, "tracefs", 0, NULL) < 0 && errno != EBUSY) {
		say("IP_MOUNT_TRACEFS_ERRNO=%d\n", errno);
		errors++;
	}

	if (read_label(label, sizeof(label)) == 0)
		say("IP_INITIAL_LABEL=%s\n", label);
	else
		say("IP_INITIAL_LABEL_ERRNO=%d\n", errno);

	if (load_file("/policy.bin", &policy, &policy_size) < 0) {
		say("IP_POLICY_READ_ERRNO=%d\n", errno);
		errors++;
	} else if (write_file(AA_ROOT "/.load", policy, policy_size, 1) < 0) {
		say("IP_POLICY_LOAD_ERRNO=%d\n", errno);
		errors++;
	} else {
		say("IP_POLICY_LOADED_BYTES=%zu\n", policy_size);
	}
	free(policy);
	if (errors)
		goto out;

#ifdef DIAG_MODULE
	{
		int mfd = open("/aa_ref_probe.ko", O_RDONLY | O_CLOEXEC);
		long mrc;

		if (mfd < 0) {
			say("IP_DIAG_MODULE_OPEN_ERRNO=%d\n", errno);
		} else {
			mrc = syscall(SYS_finit_module, mfd, "", 0);
			say("IP_DIAG_MODULE_RC=%ld\n", mrc);
			if (mrc < 0)
				say("IP_DIAG_MODULE_ERRNO=%d\n", errno);
			close(mfd);
		}
	}
#endif

	marker_fd = open(TRACE_ROOT "/trace_marker", O_WRONLY | O_CLOEXEC);
	if (marker_fd < 0) {
		say("IP_TRACE_MARKER_ERRNO=%d\n", errno);
		errors++;
		goto out;
	}
	if (setup_trace() < 0) {
		say("IP_KPROBE_SETUP_ERRNO=%d\n", errno);
		errors++;
		goto out;
	}
	say("IP_KPROBE_SETUP_RC=0\n");

	res = mmap(NULL, sizeof(*res), PROT_READ | PROT_WRITE,
		   MAP_SHARED | MAP_ANONYMOUS, -1, 0);
	if (res == MAP_FAILED) {
		say("IP_MMAP_ERRNO=%d\n", errno);
		res = NULL;
		errors++;
		goto out;
	}
	memset(res, 0, sizeof(*res));
	worker = fork();
	if (worker < 0) {
		say("IP_WORKER_FORK_ERRNO=%d\n", errno);
		errors++;
		goto out;
	}
	if (worker == 0) {
		run_workload(res);
		_exit(0);
	}
	if (waitpid(worker, &wstatus, 0) < 0) {
		say("IP_WORKER_WAIT_ERRNO=%d\n", errno);
		errors++;
	}
	if (WIFEXITED(wstatus))
		worker_exit = WEXITSTATUS(wstatus);
	if (worker_exit != 0) {
		say("IP_WORKER_EXIT=%d\n", worker_exit);
		errors++;
	}
	errors += res->errors;
	marker("PHASE_WORKER_REAPED");
	marker("PHASE_POLICY_REFRESH_BEGIN");
	if (load_file("/policy-refresh.bin", &policy, &policy_size) < 0) {
		say("IP_REFRESH_READ_ERRNO=%d\n", errno);
		errors++;
	} else if (write_file(AA_ROOT "/.replace", policy, policy_size, 0) < 0) {
		say("IP_POLICY_REPLACE_ERRNO=%d\n", errno);
		errors++;
	} else {
		say("IP_POLICY_REPLACED_BYTES=%zu\n", policy_size);
	}
	free(policy);
	policy = NULL;
	marker("PHASE_POLICY_REFRESH_END");
	sleep(CLEANUP_SECONDS);
	marker("PHASE_CLEANUP_SLEEP_END");

	if (write_text(TRACE_ROOT "/tracing_on", "0", 0) < 0) {
		say("IP_TRACE_STOP_ERRNO=%d\n", errno);
		errors++;
	}
	say_file(TRACE_ROOT "/kprobe_profile", "IP_KPROBE_PROFILE ");
#ifdef DIAG_MODULE
	say_file("/proc/aa_ref_report", "IP_REF_REPORT ");
#endif
	{
		size_t trace_size = 0;
		char *trace = read_trace(&trace_size);

		if (!trace) {
			say("IP_TRACE_READ_ERRNO=%d\n", errno);
			errors++;
		} else {
			say("IP_TRACE_BYTES=%zu\n", trace_size);
			analyze_trace(trace);
			free(trace);
		}
	}

out:
	say("IP_PROFILE_CHANGES_OK=%d\n", res ? res->changes_ok : 0);
	say("IP_CHILD_WRITES_OK=%d\n", res ? res->writes_ok : 0);
	say("IP_PARENT_READS_OK=%d\n", res ? res->reads_ok : 0);
	say("IP_EXIT_STATUS=%d\n", res ? res->child_status : 0);
	say("IP_ERRORS=%d\n", errors);
	if (errors || !res || res->changes_ok != N_PROFILES ||
	    res->writes_ok != N_PROFILES || res->reads_ok != N_PROFILES)
		say("IP_RESULT=INCOMPLETE\n");
	say("IP_PROBE_END\n");
	if (marker_fd >= 0)
		close(marker_fd);
	power_off();
	return 0;
}

===== policy.profile =====

#include <tunables/global>

profile ap_base flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p0 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p1 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p2 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p3 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p4 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p5 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p6 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p7 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p8 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p9 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p10 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p11 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p12 flags=(attach_disconnected) {
  capability,
  file,
  unix,
  change_profile,
}

===== policy-refresh.profile =====

#include <tunables/global>

profile ap_base flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p0 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p1 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p2 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p3 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p4 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p5 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p6 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p7 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p8 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p9 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p10 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p11 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}

profile ap_p12 flags=(attach_disconnected) {
  deny /__aa_refresh_marker__ rwklm,
  capability,
  file,
  unix,
  change_profile,
}
