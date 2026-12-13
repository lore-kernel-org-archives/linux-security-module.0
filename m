Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187210;
	b=GWwZ8IQiUKthejcofoImMV3wwFP2vQgzClkqCR7egs36sdAMsU7slaMOkoGbAjmWz+TE
	 e2Qr7uFwJC5EggECRxbacAjHdv7qrMo0c2p0pTkBLwQF4Rd65b/o5vMdGrIH5XQSZjcy8
	 55S11pyZN1nGOSbtIUh63gLE13WoOZ4jxygARbDVFsO9Tl/S20IO2hBYWr9bS+7aspPQ0
	 GPqPM8ULbjhHHjnfab/95+XlfFgorl8QE35oEbnVNgqXDuymqEbMociUKW8ASUF6y3Sut
	 QWyJe0mqtJ84qYX5h/uvIuj+VVAVT8nStNdKAREjgQBXarb7cZ2CfCI3WFIXw+mkeKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RRY/BYa2GMynpCBgkRczgCzlDPh4FNvFYvngXkonCHU=;
	b=e91GSpCY5Pho/gwVsyLbrn9dw/ca+jhKek6LivjMviXmbQNIsTo8kuxPW2Lnl5f/6Izg
	 dAALsMfXMccuCjdyBKW0Q709xV1y9bOavMBcvls2RUtYmgJR7PtK2wBN0KWUBsetGwyaz
	 UeXlemIy0aLb3W0MGeSccUC/8MS0oqwBxfnaR6UE3TtAJ3PXqrP+yOlQDu4sy/5ZChkUf
	 A2Oo3QQ76eNUoigR6IUr0fEG/fc9ykqIpDCCkXi8W2YipHIq/d//Xtdya/1B2NWLK8LvG
	 OFIenb9LV74peqy6kosZzL78ZPIz/hhlec4UFx1hraweXXkdsSr4eDkwRgxmvOy6V+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=XBbUZ4em;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0397606A327
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 18:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0397606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=XBbUZ4em
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id B0A823F1B8
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 18:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797187207;
	bh=RRY/BYa2GMynpCBgkRczgCzlDPh4FNvFYvngXkonCHU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=XBbUZ4emtxKGZMenxI2McqqXCCV4VhEQmr2f1xe5Ic1/o/Z8rLeF+RxwOQT8nW2oq
	 EgPYJ9+3agBaLuJfZFTcJVxjAmJqubkSBQt4wuoSyAbgbAgI1PErrWhFjEzP3LT0uo
	 b8jxnIRV5S8CF1bHIXd4XUxozsaD33EltU/JVV1uqaVGPve0Q9/yQrBzrhAR4+NxhJ
	 crL/RIoO/GG7ShO1Tx23uywoS1PfQmj3HFqnv57SwFd1PKOZj3csPqlRhoojkHfP2+
	 /Md58wskxHf7lgq3a/MgSDreqCXKlSpiferNzTfaAKG7GGDalHV8u/+3f2d5RRgaRz
	 Xq3f/SeXMHDwaPanlX4sc/ZqKkzAtq5PM5abwBKV6CQYc5I8NCLImxrxLTjO2nJPMc
	 Ghz55xzqmuTHQWfA9RsziiMlUV1q4Dx/HCQvVNf2D8xKULXB/OeZC8QxAB0cW4dNfN
	 US11HfCBf1Z3qDNM/+Vc6T0j5Bt/jkpf+IZWvoYubAQ5jHaJPosQCnmZ0+LGbDl52H
	 N2gbqXWpzjU4uL+oYUvr52eZX/EW2GRntZOvlFIK8gEj6vt9BFI2rKHtFKIVLpeqS2
	 /nQsZeG5EAqlDO7wukvacBJ0Sz5rHEf6+TpO2EVDj8sIJ7ktlXKV9Fm5ueQkrEdLkZ
	 DifHcTIWMbfFpl54LRtwKRVE=
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso14423765e9.3
        for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 10:40:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187207; x=1797792007;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRY/BYa2GMynpCBgkRczgCzlDPh4FNvFYvngXkonCHU=;
        b=BpZJ9EXzWzu4O2TKzNj7bavuti69Mz8O62I34gG5enVOFud43RH2Ovw57sBlyeyJx0
         NwTNu/fBO7hXnXJrrfnootXVnWhUeale8vDQL+KwGHRYX+1Uye5JuN+N7HsGwMTk23MM
         4hFRUIRG/nzsLBRduArC050e3EIoaRyRO7z4qyIDilmXHm8qgsM40Xzd71zr8QDPPokt
         hSwx9JTV2C6EH5MyZ/s2mhfQJ9rdaK1njAAPlHoYXtHARZaAT5c8HeQ2P2gwZgdMZR7W
         bclCPMPlwOkSlGQ0AgrtFWvKcYq2H/iatH/VWywGup1zzvw5aB0rPT4T/kHnSMonyOKy
         5rzA==
X-Forwarded-Encrypted: i=1; AL+hErHUqO2wb+gaLOa0oJAbY/grcfTGvNRCBhMSthrO7gqCP9vZY3y8wUNpBJvN/R/SSpgTubyWubmass4xbnY55Z90UXijFYo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+22nWEyUHm1BfyHObIBSRCmhNzmFKcrfaQK4jF4wmZUHSyiQ0G
	w1J4or6a+XXKYumbnmeuG4CfzGIOTbpdoqbHrFBi0h5l+0CMUP6q662U/hEFXzbLJp/nnKAEO1O
	ryCWEzeUG7ty0iAnfSNeBd+UuNfS1GKqtNGD7un1MqttExnT+E1s/jL5+N1RqxFPwmyzZdILajL
	Wspi/81+MGcAzF7qCiDg==
X-Gm-Gg: AZFdTZeIRulbynWYRcWlBEFlTaSwh/2nMCWjcyG4tTVJd1UyRZTYDVme+642LAt/OwA
	JB1zsSgNLU4EEQDommvcmVZ2/ryXMQNW9f2VMyvkQOFjxAll1z/4reEObOXdqbSEVya1uENRS+o
	If96b1QTf21CHk9f1SSB9u2U3f8Jg6TwIRAxr9uY1D89ChTL3xlcmt81PqY0JM0VPvD/hUhm66q
	mHtU4J3mrGFZjRh8YA9czquAomg/U/DSMPv2sAD/tG99efc+cZ2J0/fQH3LFR0//xhjFTowf6+n
	xbTMSy4xtPISIBjEtU9Yq3Umb4ptiQiC7VIyMPxXHuihOdQDr6sYuhuw/7LN7T0yAc4MovA35d0
	de3QOtyIdcXuilB67P5z9fdpodb+hSbRz/YOyVd31ff3HBsN/SERiBDNwnOjpDzk5wUYsE1ujRl
	B5JyuL/5C8W3+sjWRovTan4ZooCxpxIhr0faNWA0mliHtCzz7Ksy8g2/XPvS2JTJpUr/1ay726h
	4v4p3kpc5I=
X-Received: by 2002:a05:600c:888a:b0:4bc:67b9:d1f3 with SMTP id 5b1f17b1804b1-4bc67b9d3damr36450445e9.6.1797187207157;
        Sun, 13 Dec 2026 10:40:07 -0800 (PST)
X-Received: by 2002:a05:600c:888a:b0:4bc:67b9:d1f3 with SMTP id 5b1f17b1804b1-4bc67b9d3damr36450175e9.6.1797187206739;
        Sun, 13 Dec 2026 10:40:06 -0800 (PST)
Received: from t-14 (2a01cb040dd62200acd87ec2fba55acc.ipv6.abo.wanadoo.fr. [2a01:cb04:dd6:2200:acd8:7ec2:fba5:5acc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc3a45a387sm96329285e9.13.2026.12.13.10.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:40:06 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: John Johansen <john.johansen@canonical.com>,
	John Johansen <john@apparmor.net>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	=?utf-8?q?Maxime_B=C3=A9lair?= <maxime.belair@canonical.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org
Subject: [PATCH] apparmor: require root ns admin to write global params and sysctls
Date: Sun, 13 Dec 2026 19:40:02 +0100
Message-ID: <20261213184004.1571290-1-fabrice.derepas@canonical.com>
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

The apparmor module parameters (mode, audit, debug, lock_policy, and the
aabool parameters hash_policy, export_binary, audit_header and
logsyscall) and the apparmor sysctls
(unprivileged_userns_apparmor_policy, apparmor_display_secid_mode and
apparmor_restrict_unprivileged_unconfined) each back a global variable
that applies to every policy namespace, including the root namespace.
Their write handlers check aa_current_policy_admin_capable(NULL). With a
NULL namespace, aa_policy_view_capable() uses the caller's view
namespace (labels_view() of the current label), so the check asks
whether the caller may administer its own namespace, not the root
namespace that these globals also govern.

Consider a root task (uid 0) that holds CAP_MAC_ADMIN in the initial
user namespace and is confined by the stacked label root_p//&:X:p,
where an administrator delegated policy namespace X and both root_p and
:X:p allow "capability mac_admin".  Its view namespace is X, so the
check only requires policy admin over X, and the task can write the
globals:

  - mode: "complain" puts every profile in complain mode, so accesses
    that the profiles merely do not grant are allowed and logged instead
    of denied; "kill" turns audited denials fatal.
  - lock_policy: a one-way switch; afterwards every policy load,
    replace and remove fails until reboot, including for the root
    namespace admin.
  - audit: "quiet" suppresses audit records, denials included, for
    every profile.
  - the other parameters and the sysctls are global as well, e.g.
    apparmor_restrict_unprivileged_unconfined applies system-wide.

A task labelled only :X:p is not confined by root namespace policy at
all and gains nothing here.  The stacked case is the one that matters:
the root_p component cannot be replaced from the task's view, but these
globals let the task weaken it.  A root namespace profile can already
deny writes to the files under /sys/module/apparmor/parameters/ and to
the AppArmor sysctl files; this change makes the check not depend on
such a rule.  Privileged LXD and Incus containers on a stacking host run
under a stacked label of this kind, "<profile>//&:<ns>:"; the profiles
LXD and Incus generate deny writes to these files unless
security.nesting is enabled (from their sources, not tested).

Pass root_ns to the setters so that a write requires policy admin over
the root namespace.  apparmor_dointvec() handles both reads and writes,
so it passes root_ns only for writes; reads keep the existing check
against the view namespace, and the module parameter getters, which use
aa_current_policy_view_capable(NULL), are unchanged.

These checks have never required policy admin over the root namespace:
the namespace argument has been NULL since it was added to the
parameter setters by commit fd2a80438d73 ("apparmor: add ns being
viewed as a param to policy_admin_capable()"), and since
apparmor_dointvec() was added by commit e3ea1ca59ada ("apparmor: sysctl
to enable unprivileged user ns AppArmor policy loading").

This is hardening of a privileged configuration: it needs the uid 0,
CAP_MAC_ADMIN and stacked-label setup above, and an unprivileged task
gains nothing.

Found with AWP (https://github.com/canonical/awp) using the
Common Criteria driver (--driver cc).
AWP drives the Frama-C analyzer; the analysis, the fix and this
changelog were prepared with AI assistance (Claude Opus 5.5).

Tested on v7.4-rc6 under QEMU with the stacked task above, where
root_p does not allow chown and :X:p does.  Before this change the task
set mode to complain, after which its chown was allowed, and it set
audit, debug, logsyscall, lock_policy and all three sysctls; the
lock_policy write then made the root namespace admin's profile replace
fail.  With this change each of those writes fails with EPERM, the task
can still read mode, audit, debug, logsyscall, lock_policy and the
sysctls, and an unconfined root task can still write mode, audit, debug,
logsyscall and the sysctls.

Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---

Notes:
    No Fixes: tag: as the history paragraph says, these checks never
    required policy admin over the root namespace, so no single commit
    broke them.
    
    Related, unmerged: Maxime Belair's "[PATCH 3/8] apparmor: add
    AA_CLASS_POLICY_NS class and ns_quota audit"
    (https://lists.ubuntu.com/archives/apparmor/2026-July/014821.html)
    adds apparmor_dointvec_root_admin() for a new sysctl, gated on
    aa_current_policy_admin_capable(root_ns), with a comment that admin
    over the caller's own namespace is not enough.  If both land, the
    write checks of apparmor_dointvec() and apparmor_dointvec_root_admin()
    become the same (the latter also checks reads against root_ns), so the
    two handlers could be merged.
    
    Based on v7.4-rc6 (292ac9b693fa).  The changed lines are identical in
    apparmor-next and linux-next as of 2026-12-13, and the patch applies to
    both.

 security/apparmor/lsm.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index eaebc3c60..25e9e8164 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -2033,7 +2033,7 @@ static int param_set_aalockpolicy(const char *val, const struct kernel_param *kp
 {
 	if (!apparmor_enabled)
 		return -EINVAL;
-	if (apparmor_initialized && !aa_current_policy_admin_capable(NULL))
+	if (apparmor_initialized && !aa_current_policy_admin_capable(root_ns))
 		return -EPERM;
 	return param_set_bool(val, kp);
 }
@@ -2051,7 +2051,7 @@ static int param_set_aabool(const char *val, const struct kernel_param *kp)
 {
 	if (!apparmor_enabled)
 		return -EINVAL;
-	if (apparmor_initialized && !aa_current_policy_admin_capable(NULL))
+	if (apparmor_initialized && !aa_current_policy_admin_capable(root_ns))
 		return -EPERM;
 	return param_set_bool(val, kp);
 }
@@ -2178,7 +2178,7 @@ static int param_set_debug(const char *val, const struct kernel_param *kp)
 		return -EINVAL;
 	if (!val)
 		return -EINVAL;
-	if (apparmor_initialized && !aa_current_policy_admin_capable(NULL))
+	if (apparmor_initialized && !aa_current_policy_admin_capable(root_ns))
 		return -EPERM;
 
 	i = aa_parse_debug_params(val);
@@ -2206,7 +2206,7 @@ static int param_set_audit(const char *val, const struct kernel_param *kp)
 		return -EINVAL;
 	if (!val)
 		return -EINVAL;
-	if (apparmor_initialized && !aa_current_policy_admin_capable(NULL))
+	if (apparmor_initialized && !aa_current_policy_admin_capable(root_ns))
 		return -EPERM;
 
 	i = match_string(audit_mode_names, AUDIT_MODE_NAMES_COUNT, val);
@@ -2234,7 +2234,7 @@ static int param_set_mode(const char *val, const struct kernel_param *kp)
 		return -EINVAL;
 	if (!val)
 		return -EINVAL;
-	if (apparmor_initialized && !aa_current_policy_admin_capable(NULL))
+	if (apparmor_initialized && !aa_current_policy_admin_capable(root_ns))
 		return -EPERM;
 
 	i = match_string(aa_profile_mode_names, PROFILE_MODE_NAMES_COUNT,
@@ -2440,7 +2440,7 @@ static int __init alloc_buffers(void)
 static int apparmor_dointvec(const struct ctl_table *table, int write,
 			     void *buffer, size_t *lenp, loff_t *ppos)
 {
-	if (!aa_current_policy_admin_capable(NULL))
+	if (!aa_current_policy_admin_capable(write ? root_ns : NULL))
 		return -EPERM;
 	if (!apparmor_enabled)
 		return -EINVAL;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

