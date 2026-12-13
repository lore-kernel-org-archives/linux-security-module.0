Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185541;
	b=Nxv2tdD4R25Gy9+yIH92xkchvZVo7xLiC+T0yhnt6ATB2u7nfVOuDBhaNKo8EjaaFnnb
	 EpaL4emKvDWuOZsHE191UXLhh/HMGbyqCYlK7eLKsA5b23h9FCpYYTHlImOT73UVv+wPR
	 5GcB4ZVXn7AceFxVTRfFFd/qB8i2ETt4WTtpx7pVBBtH83wffTWlSlz6dT5TF0MJOIGSP
	 ysvBViqNf4fUnj3jaLdjSLQGGo7EOJPYzvvwGQNBYjToYajsKKhtEdI2QhzSsycdEpfBl
	 ktZaBrTlbH9F1WaJDjmTqwPu5qP5hb0phpkY/PROhEZkLrVkgGOEtb19jCsfudDvcxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=it2RV9kK8Q9JPnFPbl5chcbwodZ4muU0RiU9JJMzuqM=;
	b=4VIigwRy7vCfy4F9Yfvwtm0FqNK+0Keb/jt/oXCcwlNH/qQvusF1FC+HYKqh9A0W0bDe
	 553k2cW4J4VZ5vgGZrA/3PLDiRFsAITEO3KontSPShjWI2Yzxk8p6roYSHp8RKyVgW9Zj
	 7CQfK1aeoKJD3UUDbdoeQVqLvXYw+j71JXY/NC5g+WCm1e5M9RwQPRgUQBA+Y7/33IIqW
	 jYyy2SBw3+or3fw2G2Tvevs5QCl4WWAcGATrasAFnz9M38ziWdEAj095QEbobraKqP2yS
	 eyuWBo5uZWBz5JubiD5o6pwF8vVXuuCqm3bi6LmcVDl2BISmE28oZfZozaLlRkPxfgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=GuSvm+nP;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FB2606A329
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 18:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FB2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=GuSvm+nP
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 3E5733F1BF
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 18:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797185538;
	bh=it2RV9kK8Q9JPnFPbl5chcbwodZ4muU0RiU9JJMzuqM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=GuSvm+nP3qwYO/bf1EZ/rdaBKWCyvC/UP9LxmgiWcPwJC1WXiZ9w+u4G0r05GvxpL
	 1Ox6Tjw1lCRKoE0F2d5aA56wnkVlrEeRpBHSsBMLniLF8wM+teYURCd66ITgevW11X
	 mEViHRYbQi/9PtuzvGhXDQBpzvPE+R7WwSAw102FHyN2ObvErsTYqUFP3OFKvCDnUr
	 ncSCpPe6rpBn/86iC/7mc7r4sfDbsSPHJ+LaFjCEr4wlBvCglzm2/qnifmb2goz45e
	 h2lZ9Dhmt3CfN7DbICTtJ/BTlORQjutWupsOwu9xmXabGYoA9kF5+2vTvH3TRhXqEI
	 jnLBYaGk1UD89otpBjNe5oYAhhgGaHr3ALvy5cO5KuIgVo6zMamJ16OvT3RYyriQeW
	 0qSaMShZ9B+Bq+gUqzkvb2e77O2bmPd6d6XsPSOydyGDV9u6TWUMXJDVkGogYdNpBL
	 V9dlkr2g6i+FKw0SWBIaY/ykCw0ZFMZ1+bh6H6XEKRU2UXhPx4XH+IqKjkjRr6QnUU
	 qraYXyaqxRtgW4uNn+8c1iCwcr05uwBcp1WkudOuiqABorPtM1MgefACks5ZOTJsOV
	 UaULd9m1rVCqgliO32M3KyXyXUSoLIFYgB0TixpmqL4oePsxPSaNfJXlJTc0/BGT0N
	 4AwjWkGwDBiN5k5dISvfT+Zg=
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so18380365e9.2
        for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 10:12:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185538; x=1797790338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=it2RV9kK8Q9JPnFPbl5chcbwodZ4muU0RiU9JJMzuqM=;
        b=HOw/UPKiQkqzt92d6rctFpwh4+++erDF96vnlrHAKwV9aLjhGlxhgraWdy1Xscd4qV
         R+61nvHG51Piqh8aXrJiw9LjmqUnG82m/S0XXytcH4gHLl1wCzC6zQmdWCuXef8ipvWm
         p0RlApEDs1b7cwLu0PbXXOe5g4TDoymdhz71znCR2XeubfToKaEVeCOka/nOe9c8r4fW
         hRAs3RX8O0IuTAZ9LKB6iiMIcAlYrvRy70YzYmmt+d4T9f9bNnDW2M6S2/JHSkSCKxeI
         i7FUK68RvD9aSChMaeyUghZnIE/MocGxQo3qNy2voXoR2N+0GISJpijxIt/ST+AlsGvc
         JPfA==
X-Forwarded-Encrypted: i=1; AL+hErF3aZ12an2lL/gvD0VBS+/u5Y7+P+LZ8L5FzWv5/Krxs0Z4HuEc5oTqdrUXHvQb0XU14gMxACK9+Nbz7MEAQU4x4HqWlgQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RFmYuXp90c7CwepQexRTfbsHeVanTiv37C4oE+zLQxLMPOaTm
	Y1018DRR+o8HZUNaw6RgeE9fnLIYAr7/2mJuUeFHOa4MxLMccrdZD2/H1OpLw73mehWmtFZaKeb
	Wel+BVl/CWrFtjEQriJSjdhglJCvJs4272AHXV5+AwxWir7KVo2N5zAf5yoReMRtKLB6+ckNNnp
	latGmhHJbL67jlYxhs0w==
X-Gm-Gg: AZFdTZeSEOnJ0I/tIyd9gy8fZzteXpQiclMg1mND6q7Ntt0WDeBpytVFYfK3KBYwvTF
	/1aBtbeKkdcxMOLfEu6ZzQJehfJ9Gtb0iyJXm4cX2lTNzaPqw2fkO1Xs/nY8bWMrScxD3wBtqDk
	6Hp5u6E4CzCH6A7UhHUCgw3zNYzhbuLysXyjNSIhTJnjhWCPzhHwu5J+FxKnJKk9SBGRs5Di4TJ
	0UdQd3BtzVD+qheTKv324KgBdBoMYjojCXL67rjlyQ2gbO3l6LrpLRzJMnrkieOuQKFCNm2/0Y6
	w/l4AMD2dIykP4c2seOy4ogREAF1Bi1d02FaCUBYLmRkv8V2RajhKqbhX8ywjiWsekYfKf61Izw
	U1vZqV5g+SXC3KntrQu7Pm1k0LpY8e1R4maPxdVZMAJ5M2LoC++79nvO5oq0sz8p9CEBexmMptO
	B53vqAbgWy4umHB1Yd1Zg5Na3U5PCKsbNjrldvL9/jr6+kcOmVQ/h6WuiK2uf5BYqMKDBXLYGvt
	qTp641UIxE=
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr42304675e9.17.1797185537797;
        Sun, 13 Dec 2026 10:12:17 -0800 (PST)
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr42304405e9.17.1797185537253;
        Sun, 13 Dec 2026 10:12:17 -0800 (PST)
Received: from t-14 (2a01cb040dd62200acd87ec2fba55acc.ipv6.abo.wanadoo.fr. [2a01:cb04:dd6:2200:acd8:7ec2:fba5:5acc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm152014155e9.2.2026.12.13.10.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:12:16 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: John Johansen <john.johansen@canonical.com>,
	John Johansen <john@apparmor.net>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Maxime Belair <maxime.belair@canonical.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] apparmor: check admin rights on the parent ns in ns mkdir/rmdir
Date: Sun, 13 Dec 2026 19:11:58 +0100
Message-ID: <20261213181201.1545866-1-fabrice.derepas@canonical.com>
X-Mailer: git-send-email 2.53.0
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

ns_mkdir_op() and ns_rmdir_op() create and remove a policy namespace
under the namespace that owns the "namespaces" directory being
modified (dir->i_private), but they call aa_may_manage_policy() with
ns == NULL. aa_policy_view_capable() then substitutes the caller's
view namespace, so its aa_ns_visible() check compares that namespace
with itself and always succeeds. The namespace that is actually
modified is never checked.

The .load, .replace and .remove handlers pass the namespace that owns
the file, so a task whose label is in a child policy namespace cannot
load policy into its parent. The namespace directories do not apply the
same rule. A task that is confined in a child namespace and otherwise
passes aa_policy_admin_capable() can reach the parent's "namespaces"
directory through the "policy" symlink. It can then create namespaces
under the parent and remove sibling namespaces together with all of the
policy loaded in them.

It can also remove its own namespace. destroy_ns() redirects the removed
namespace's unconfined label to the parent's unconfined label, and each
removed profile is redirected to the removed namespace's unconfined
label. A task confined only by profiles of the removed namespace
therefore ends up unconfined in the parent namespace. A task whose label
is a stack, "<outer>//&:<ns>:..." with the outer profile in the parent
namespace, keeps its outer profile, but its label then resolves to
"<outer>//&unconfined". This happens immediately when the namespace
component is that namespace's unconfined label, and after the next exec
when it is a profile. Its view is then the parent namespace. If the
outer profile allows mac_admin, the task passes the parent's
policy-admin check and can remove its own outer profile (or, through the
same check, replace it).

In practice the caller must be root in the initial user namespace,
with CAP_MAC_ADMIN allowed by its profile and policy not locked. Root
in a child user namespace can pass aa_policy_admin_capable(), but it
is normally refused write access to the "namespaces" directory, which
is owned by the global root with mode 0755.

Privileged LXD and Incus containers can meet these conditions. From
their sources (not tested here): when the host supports stacking and the
daemon runs unconfined, a privileged container keeps CAP_MAC_ADMIN and
runs under the stacked label "<profile>//&:<ns>:", whose namespace part
is that namespace's unconfined label. Its generated profile allows all
capabilities and mounting securityfs, and does not deny writes under
/sys/kernel/security/apparmor/. Root in such a container can therefore
remove the policy namespaces of other containers, discarding the policy
loaded in them. It can also remove its own namespace and, as described
above, then remove its outer profile. The kernel side of this was
observed under qemu with an equivalent stacked label. LXD and Incus
document privileged containers as not root-safe.

The behaviour above was reproduced on v7.4-rc6 under qemu, with a task
confined in a child namespace and with stacked labels. With this patch
the namespace mkdir/rmdir requests from such a task fail with EACCES
("not policy admin"). Namespace mkdir/rmdir by a root namespace
administrator, or below the caller's own namespace, is not affected.

Take the parent namespace reference before the permission check and
pass it to aa_may_manage_policy(), so the request is allowed only
when the parent is the caller's namespace or one of its descendants,
as for the policy load files. Drop the TODO comments that flagged the
check.

Found with AWP (https://github.com/canonical/awp) using the
Common Criteria driver (--driver cc).
AWP drives the Frama-C analyzer; the analysis, the fix and this
changelog were prepared with AI assistance (Claude Opus 5.5).

Fixes: 4ae47f33354a ("apparmor: add mkdir/rmdir interface to manage policy namespaces")
Cc: stable@vger.kernel.org # v4.13+
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---

Notes:
    How this was found and tested: found with AWP, as stated in the commit
    message, while looking at the policy-load write paths. Tested on
    v7.4-rc6 under qemu (TCG) with a busybox initramfs and apparmor_parser.
    The behaviour described in the commit message was run before and after
    the patch, with must-deny controls and a root namespace administrator as
    a positive control. Not tested on hardware, with a distribution policy,
    or with LXD/Incus. Build-tested with W=1 (no new warnings). A reproducer
    will follow privately to the AppArmor maintainers.
    
    Affected range: the check has been made against the caller's own
    namespace since 4ae47f33354a, first released in v4.13.
    
    The LXD/Incus paragraph is from source reading only (lxd 45b1aef, incus
    767b9a0). A privileged container keeps CAP_MAC_ADMIN only when the host
    supports stacking and the daemon is not stacked (lxd
    lxd/instance/drivers/driver_lxc.go:668-673, incus
    internal/server/instance/drivers/driver_lxc.go:853-858). The stacked
    label is set at lxd driver_lxc.go:942-943 and incus
    driver_lxc.go:1086-1087, only when the daemon is unconfined. Both
    conditions hold when the daemon runs unconfined on a stacking host, the
    case described in the commit message. LXD and Incus both accept an
    existing namespace (EEXIST) when a container starts
    (lxd/apparmor/apparmor.go:171-191, incus
    internal/server/apparmor/apparmor.go:80-96), so a namespace created in
    advance under the expected name would be reused. It stays empty, because
    the caller cannot load policy into it. LXC itself creates a namespace
    only with lxc.apparmor.profile=generated, and its default configuration
    drops mac_admin.
    
    Maxime Belair's series "apparmor: mediate the policyns permission
    rule" (not merged) adds aa_policyns_create_perm() in __aa_create_ns()
    and an aa_policyns_perm(..., AA_POLICYNS_REMOVE) check in
    ns_rmdir_op():
    https://lists.ubuntu.com/archives/apparmor/2026-July/014862.html
    https://lists.ubuntu.com/archives/apparmor/2026-July/014863.html
    It keeps the NULL namespace argument to aa_may_manage_policy(), so the
    admin check is still made against the caller's own namespace. The two
    patches change the same lines in ns_mkdir_op() and ns_rmdir_op() and
    will conflict textually.

 security/apparmor/apparmorfs.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/security/apparmor/apparmorfs.c b/security/apparmor/apparmorfs.c
index a99366467..f2c1ef4be 100644
--- a/security/apparmor/apparmorfs.c
+++ b/security/apparmor/apparmorfs.c
@@ -2086,19 +2086,20 @@ static struct dentry *ns_mkdir_op(const struct mnt_idmap *idmap, struct inode *d
 				  struct dentry *dentry, umode_t mode)
 {
 	struct aa_ns *ns, *parent;
-	/* TODO: improve permission check */
 	struct aa_label *label;
 	int error;
 	bool needput;
 
+	parent = get_ns_common_ref(dir->i_private);
 	label = begin_current_label_crit_section(&needput);
-	error = aa_may_manage_policy(current_cred(), label, NULL, NULL,
+	error = aa_may_manage_policy(current_cred(), label, parent, NULL,
 				     AA_MAY_LOAD_POLICY);
 	end_current_label_crit_section(label, needput);
-	if (error)
+	if (error) {
+		aa_put_ns(parent);
 		return ERR_PTR(error);
+	}
 
-	parent = get_ns_common_ref(dir->i_private);
 	AA_BUG(d_inode(ns_subns_dir(parent)) != dir);
 
 	/* we have to unlock and then relock to get locking order right
@@ -2137,19 +2138,20 @@ static struct dentry *ns_mkdir_op(const struct mnt_idmap *idmap, struct inode *d
 static int ns_rmdir_op(struct inode *dir, struct dentry *dentry)
 {
 	struct aa_ns *ns, *parent;
-	/* TODO: improve permission check */
 	struct aa_label *label;
 	bool needput;
 	int error;
 
+	parent = get_ns_common_ref(dir->i_private);
 	label = begin_current_label_crit_section(&needput);
-	error = aa_may_manage_policy(current_cred(), label, NULL, NULL,
+	error = aa_may_manage_policy(current_cred(), label, parent, NULL,
 				     AA_MAY_LOAD_POLICY);
 	end_current_label_crit_section(label, needput);
-	if (error)
+	if (error) {
+		aa_put_ns(parent);
 		return error;
+	}
 
-	parent = get_ns_common_ref(dir->i_private);
 	/* rmdir calls the generic securityfs functions to remove files
 	 * from the apparmor dir. It is up to the apparmor ns locking
 	 * to avoid races.

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

