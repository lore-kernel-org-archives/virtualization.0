Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873661;
	b=wXEXqXjCxylg50c89HGf2ofRf1bg3zDktnutFuOm8V2A3/bKi2UNMbb9Ns8JR//JAyv9
	 19CQQR3FPL1VknpQizEKML5+f53oTZUbyQwWGA0I8kcy+HSxpUEuVRoAc0+GzAKueMClD
	 T5tEztzond1auOGDb7Wt537LQCtPO9AezRz/6Neoiac7eC0WHNHB5gIvvrIfwzWQ8/c/W
	 D1edu6GJaZACxB4Hn/BqbMEmAQTXfzmzwxcoOYZi2WdWZHpxDayj8luxtkKA1RSTTkbFz
	 q8+Jh4SmCE7Y9Ow2bmGzpVktnDt2evHqgNmrNbOIhaNfoNWAE4XWJG/YcwLgP2YWrGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=M3J+Vj7R76STAs8XXDj6PvSHXWx/vCrWA1y8FtReI6w=;
	b=A3qA3u3Obn4pWpdSr3U2/RJim0AJb7xtXsCLN/+rkE5JbMPLaN5Ll0F454Nv0OIRxLNI
	 KEs+jxCTfHvXb1JxXuiaz++dmqpLxxHSV+oq26rOkNujjXSOUbRA+pD++hkOGqs1kY+UE
	 00yEUAzFOliCBUD19Py9rGihsesti/veC9tIBMO6oNGhPGxL3KV7jnwEPtlXpBdSVfj00
	 4JBqhcG6FYxcgC4ub4VdANvHf7aCUScQG0/8fGxNgOJZadtbTrNCcEhUvjwvnFJcEA1Qf
	 2WiXHHAREzuRYQiNHbEH1hpejWVszSa3d+C3TzAHTbJmiQlU49S5IC5HnczhyQ7kQDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=YBCJmQwU;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D39606A32D
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 03:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=YBCJmQwU
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5569551d19dso5732851cf.0
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 19:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796873660; x=1797478460; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3J+Vj7R76STAs8XXDj6PvSHXWx/vCrWA1y8FtReI6w=;
        b=YBCJmQwUacH5bXWeLlNaI8yvmBUYMt2AKKh3L5Cl437pldsPMrQ11neB0TPNbwrPvk
         fTSE3hRK4PSSBdr6QwHfarSWWjDJ1hjWSmUfL3ytuykN+rUalyEd1Elt3zklzTZX6OCA
         YocZ8wM7YhbnlJbJiaZEvCRDXlL7eND2No5kex4ITb0q54RDPAtMgIJaxRt4dBLD7e6j
         Q8tnNQVPuqy0Mstb2gr90P0QIgcXJNvaoV1/xOW0DcCmKgPCUBvSaM/F8cH0gYTpPhtD
         QRYHlPDLdRrra9Kk41aDXHIX57WWdQqYLp09xqbrEC3NtIn6vVcEbQXl204cH4cOUKzx
         dOfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873660; x=1797478460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3J+Vj7R76STAs8XXDj6PvSHXWx/vCrWA1y8FtReI6w=;
        b=R1mb+jIe4SwE9G4Sh/lwHcYCn9iY2IEcL6v22kjK8AM+ZNDiZRepZ0Pk11IsAYOq3n
         v8QYHdFY0gE4m2rxKsdt4k9FWx+CBRnwp1EYWf/xI5v/0JE+Jsl4YfKSAkLHuuvGBZ2c
         KkaumFaFUdzYTclJ/jzNouDfaLWlcETLfUTl6Z8bK5sbuXg4liohGhHJGjn0wxuO7Z6O
         oBRsSBcxEGbJ+21G5jlh9gGCppMFOnxbFKqnOvdpYDTjnyey1ndaG7bX2U8NkK3xpWf6
         /Lu9WbbcThWOdsSu2/54KbUH0m82axBUensOeyf6irUbvtSV00443Zt/skr4dJKQVLju
         RkOA==
X-Gm-Message-State: APuU4Z/2wQ14iiYttmEBoq/PSBDX36qXRU93+pK4FXX9S/0b7FHyrmLA
	O36USCSxs4zPLlOSZ5gkX0i7JOLv9pGKAgegamHBexegC7/21AZhqeRcxvQEu2VtwA+ZKAVbMRD
	zvbl7
X-Gm-Gg: AZFdTZe2Gr8/k04p049qUltkrYF+LkCCkZ4rjOwLUBoIGRHXfdyMK3CbDnZiOiTw0Am
	K3u9AzxwkO9X5EF9jcTut0fJgq7yq64XSMABBXjQJ3if19fiG5aVH0f2gQJ3ihXHLgEzjosoD06
	qFc5wcO2/VWkka6X73O6uXWix5yIbR+wwDJaSjYD2SpCXrYdCcL5322UDxrhnw5317gYK65i2pG
	vfdc7Tbm3J2Ks38SWiMqMvAFzOYDK+6CWVNpBlobta27XzzlGIvMXERQTQs9HG31wkTEzCVRu8J
	9BM6mku45ucO3pvsy+7EywTSfMtFZA3MiXsZCbL9McPnTapd8cTqStcBvocXI5DrkxnCcIovmNt
	GdGnVzbHgwkHLWL5MLLcZuWf/rVxpg/QCXM1i3GhUcMncSSAF9cgQaCO1asv2Hrq/+ptL49gZA6
	d/+wdYYQCFkk1RFCpeMCH6q2zDnGpwno4q+oxYUeyYePjViupd6ZxlMw/3mAHr0Bd1SaO4k8Y/b
	hNFbi4roNVidPJILy7kOdrH2B2ijz2Nd7a29j2vVHN9iS1DMK6tH2leiBPg0r3tU7Py/PyzEzIx
	3rt4KHL5cLUKusIKOpjGS33Wr/k3/7gkFkFI4YeZ+J5dnfolsLBhmIDvbzhm8cvw1JdxXCNheLV
	1nQv04I3njPI0guLJpaJk3aHLVrZH
X-Received: by 2002:ac8:574b:0:b0:55b:ad12:702a with SMTP id d75a77b69052e-55e8aa66162mr23642801cf.31.1796873659852;
        Wed, 09 Dec 2026 19:34:19 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31269a8sm32406826d6.10.2026.12.09.19.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:34:19 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: virtualization@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	mst@redhat.com,
	david@kernel.org,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com,
	hannes@cmpxchg.org,
	surenb@google.com,
	peterz@infradead.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com
Subject: [PATCH] virtio-balloon: extend stats with composition and psi
Date: Wed,  9 Dec 2026 22:34:14 -0500
Message-ID: <20261210033414.3591225-1-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When doing proactive ballooning to reduce the size of a guest, some
additional vmstat information is useful in deciding how much pressure
to exert on the VM and when the VM starts experiencing undesirable
behavior (memory and io pressure).

Add 11 new statistics tags to the existing balloon stats virtqueue
for improved balloon sizing decisions. Old hosts ignore unknown tags,
so no feature negotiation is required.

New memory composition stats (bytes):
  S_DIRTY:         dirty pages awaiting writeback
  S_WRITEBACK:     pages under active writeback
  S_ANON:          anonymous pages (for balloon ceiling calculation)
  S_INACTIVE_FILE: inactive file LRU (safely reclaimable subset of cache)
  S_SLAB_RECLAIM:  reclaimable slab memory

New workingset stats (counts):
  S_WS_REFAULT_A:  anon workingset refaults
  S_WS_REFAULT_F:  file workingset refaults

New PSI stats (microseconds, cumulative):
  S_PSI_MEM_SOME:  memory pressure (some stalled)
  S_PSI_MEM_FULL:  memory pressure (all stalled)
  S_PSI_IO_SOME:   IO pressure (some stalled)
  S_PSI_IO_FULL:   IO pressure (all stalled)

Export psi_system for module builds (CONFIG_VIRTIO_BALLOON=m with
CONFIG_PSI=y).

Link: https://lore.kernel.org/all/20260513165006.2790857-1-gourry@gourry.net/
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 drivers/virtio/virtio_balloon.c     | 33 +++++++++++++++++++++++++++++
 include/uapi/linux/virtio_balloon.h | 26 +++++++++++++++++++++--
 kernel/sched/psi.c                  |  1 +
 3 files changed, 58 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index b30a0ca26292..8b2dc68c46fe 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -19,6 +19,8 @@
 #include <linux/wait.h>
 #include <linux/mm.h>
 #include <linux/page_reporting.h>
+#include <linux/vmstat.h>
+#include <linux/psi.h>
 
 /*
  * Balloon device works in 4K page units.  So each page is pointed to by
@@ -417,6 +419,37 @@ static unsigned int update_balloon_stats(struct virtio_balloon *vb)
 	update_stat(vb, idx++, VIRTIO_BALLOON_S_CACHES,
 				pages_to_bytes(caches));
 
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_DIRTY,
+		    pages_to_bytes(global_node_page_state(NR_FILE_DIRTY)));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_WRITEBACK,
+		    pages_to_bytes(global_node_page_state(NR_WRITEBACK)));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_ANON,
+		    pages_to_bytes(global_node_page_state(NR_ANON_MAPPED)));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_INACTIVE_FILE,
+		    pages_to_bytes(global_node_page_state(NR_INACTIVE_FILE)));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_SLAB_RECLAIM,
+		    pages_to_bytes(
+			global_node_page_state_pages(NR_SLAB_RECLAIMABLE_B)));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_WS_REFAULT_A,
+		    global_node_page_state(WORKINGSET_REFAULT_ANON));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_WS_REFAULT_F,
+		    global_node_page_state(WORKINGSET_REFAULT_FILE));
+
+#ifdef CONFIG_PSI
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_MEM_SOME,
+		    div_u64(psi_system.total[PSI_AVGS][PSI_MEM_SOME],
+			    NSEC_PER_USEC));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_MEM_FULL,
+		    div_u64(psi_system.total[PSI_AVGS][PSI_MEM_FULL],
+			    NSEC_PER_USEC));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_IO_SOME,
+		    div_u64(psi_system.total[PSI_AVGS][PSI_IO_SOME],
+			    NSEC_PER_USEC));
+	update_stat(vb, idx++, VIRTIO_BALLOON_S_PSI_IO_FULL,
+		    div_u64(psi_system.total[PSI_AVGS][PSI_IO_FULL],
+			    NSEC_PER_USEC));
+#endif
+
 	return idx;
 }
 
diff --git a/include/uapi/linux/virtio_balloon.h b/include/uapi/linux/virtio_balloon.h
index ee35a372805d..37ec8a8466c4 100644
--- a/include/uapi/linux/virtio_balloon.h
+++ b/include/uapi/linux/virtio_balloon.h
@@ -77,7 +77,18 @@ struct virtio_balloon_config {
 #define VIRTIO_BALLOON_S_DIRECT_SCAN   13 /* Amount of memory scanned directly */
 #define VIRTIO_BALLOON_S_ASYNC_RECLAIM 14 /* Amount of memory reclaimed asynchronously */
 #define VIRTIO_BALLOON_S_DIRECT_RECLAIM 15 /* Amount of memory reclaimed directly */
-#define VIRTIO_BALLOON_S_NR       16
+#define VIRTIO_BALLOON_S_DIRTY	       16 /* Dirty pages (bytes) */
+#define VIRTIO_BALLOON_S_WRITEBACK     17 /* Pages under writeback (bytes) */
+#define VIRTIO_BALLOON_S_ANON	       18 /* Anonymous pages (bytes) */
+#define VIRTIO_BALLOON_S_INACTIVE_FILE 19 /* Inactive file LRU pages (bytes) */
+#define VIRTIO_BALLOON_S_SLAB_RECLAIM  20 /* Reclaimable slab (bytes) */
+#define VIRTIO_BALLOON_S_WS_REFAULT_A  21 /* Workingset refaults anon (count) */
+#define VIRTIO_BALLOON_S_WS_REFAULT_F  22 /* Workingset refaults file (count) */
+#define VIRTIO_BALLOON_S_PSI_MEM_SOME  23 /* PSI memory some total (us) */
+#define VIRTIO_BALLOON_S_PSI_MEM_FULL  24 /* PSI memory full total (us) */
+#define VIRTIO_BALLOON_S_PSI_IO_SOME   25 /* PSI IO some total (us) */
+#define VIRTIO_BALLOON_S_PSI_IO_FULL   26 /* PSI IO full total (us) */
+#define VIRTIO_BALLOON_S_NR	       27
 
 #define VIRTIO_BALLOON_S_NAMES_WITH_PREFIX(VIRTIO_BALLOON_S_NAMES_prefix) { \
 	VIRTIO_BALLOON_S_NAMES_prefix "swap-in", \
@@ -95,7 +106,18 @@ struct virtio_balloon_config {
 	VIRTIO_BALLOON_S_NAMES_prefix "async-scans", \
 	VIRTIO_BALLOON_S_NAMES_prefix "direct-scans", \
 	VIRTIO_BALLOON_S_NAMES_prefix "async-reclaims", \
-	VIRTIO_BALLOON_S_NAMES_prefix "direct-reclaims" \
+	VIRTIO_BALLOON_S_NAMES_prefix "direct-reclaims", \
+	VIRTIO_BALLOON_S_NAMES_prefix "dirty", \
+	VIRTIO_BALLOON_S_NAMES_prefix "writeback", \
+	VIRTIO_BALLOON_S_NAMES_prefix "anon-pages", \
+	VIRTIO_BALLOON_S_NAMES_prefix "inactive-file", \
+	VIRTIO_BALLOON_S_NAMES_prefix "slab-reclaimable", \
+	VIRTIO_BALLOON_S_NAMES_prefix "ws-refault-anon", \
+	VIRTIO_BALLOON_S_NAMES_prefix "ws-refault-file", \
+	VIRTIO_BALLOON_S_NAMES_prefix "psi-mem-some-us", \
+	VIRTIO_BALLOON_S_NAMES_prefix "psi-mem-full-us", \
+	VIRTIO_BALLOON_S_NAMES_prefix "psi-io-some-us", \
+	VIRTIO_BALLOON_S_NAMES_prefix "psi-io-full-us" \
 }
 
 #define VIRTIO_BALLOON_S_NAMES VIRTIO_BALLOON_S_NAMES_WITH_PREFIX("")
diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index 7c5381423334..117b62bf60b5 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -175,6 +175,7 @@ static DEFINE_PER_CPU(struct psi_group_cpu, system_group_pcpu);
 struct psi_group psi_system = {
 	.pcpu = &system_group_pcpu,
 };
+EXPORT_SYMBOL_GPL(psi_system);
 
 static DEFINE_PER_CPU(seqcount_t, psi_seq) = SEQCNT_ZERO(psi_seq);
 
-- 
2.56.1

