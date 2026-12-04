Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397118;
	b=Im8i1CesL/BZlsbjj3cMZfHoOITX5Ute6EBuDbECfKRe7VnpML9dL67nMIcLOxz6TNo0
	 nqpaonU/jVc+oY1UHxZdkBC8zrFmTZFHDDVM4Arf5OPlQQXtTySXM7n8zVztg4wuOdXMX
	 rP7sOmnT2bVgLdXZjTXI5ZNslBtjL51J1jB00YMx9H4HwindAUjokVwR1q/Ba9FPnZmNm
	 15JKDZDu44biv1o1igyDjSqlu3J82DO6Ysr7aQXVTMiQqqM5eTsv/uONVgcPlfixTRLcQ
	 5GVAT+KsshWnp3sCoDmhLOyIiW39TM0vJPRw8/kIWOQDxKgcfNl/i3w2m6ycmzJ07Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jDlb0mnhaflLk77aULzhoOnE7HtjK3JF1HgTy7ULxyY=;
	b=MOO/TFSLg0+PHFqj665ic8LDcdTQw3FHJvhmPHIVHG1eXIdBC4YdfMRvvCTXlCSi29rW
	 bEOxJIy9w96Kn2JKPib1/IDevWF+IQbJvqLt2AOgNB+UpZeCQmcjvFgmzW8DG5pKaEYcc
	 aY30FyrUWlmwtyvCY3jEycnbiYLghSmiRE0WuzHpAT2ZKLytBIv05jlbf2JsgerOx6UAY
	 cyACWK3O5zA5y09zZ0ptRNb/AKK+aNBBFWRd3wy78wj+EuMLxgT2/O3rSRX/IBzy9PqiX
	 tLZtvv0qtnu8MUSyQcac+i/jmXrgw0/5YE7cf2UnUdZQKI+9zzMs1Un2pVWpA37Fo5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krBsf+bB;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE61606A335
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 15:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE61606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krBsf+bB
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04f61282dso6767555ad.1
        for <virtualization@lists.linux.dev>; Fri, 04 Dec 2026 07:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397116; x=1797001916; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jDlb0mnhaflLk77aULzhoOnE7HtjK3JF1HgTy7ULxyY=;
        b=krBsf+bBJZ7L1qsViYHI6gKsgi+457UtoTLdvbxGxS0/h9fPOoayOCuGyxcg34G8rx
         N87nAtrR03EZJ46JCK82LzjMBqYLpy0gXqjRF/n9kQUbdoFWNR32JfygJ2yYnn0sp7I8
         rt6wDlzfp079zWhi58zn1fsIsNLu2wZAe4fY20SLxFgL1uxfg5LTL18dn40VjZs01jPD
         cmcWYZTHzXCkeaibRqtf6o24S8TCYN8/8dhqWbrvyK04sqG71LGD2ObRtvzVoVPSoHQE
         23YEMCux2cMOe31GkoIFG271X5UrXelMOiS1/5Ki+PlczLmxJ3MTAKfXbvk+G6linrBb
         rFkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397116; x=1797001916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jDlb0mnhaflLk77aULzhoOnE7HtjK3JF1HgTy7ULxyY=;
        b=ovMtnwQmjqasTat58PJD9ObUgMymF+P9dehBdH+6+b3M5gmmcv+mCQie7arGbj1qLN
         VtxFmCsaUEHfLJGVhttfaJmtymL6hb5pSUDeSqNYTA1ejg+UbDAW7EW4LxNTwUGia/4p
         l+dK/PB31MfdDdcfQrE6xQTZpIXf/d3dAuTcsa6DieMCnGH+iQg6rcVanXDQ64tmLi2B
         uDluSTHVjhdvRmLskP0icvAvx+efFs5VwApWNMoJ3p07mCCL68uLGCWbiU7u+b1Wk7VX
         EHyBVsrfBbvsMABEGZpTOyS4CGdJdFyoIJ0KCBC6XD9xMNw0g+8unET+hg8s93HovQ/y
         J45w==
X-Forwarded-Encrypted: i=1; AL+hErESZpy1NA8QjBfUEIm4ymh16WNpxK5NEZQnIKY0cRWbAHV78txF6DBaiUNmXI03XVbFyNWLtQ2amj4OBmu7rQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE/xNAiWS2Klc0nIeuX7KhEfSM7XrQROiSMjSwfBec4KYWYPFMS
	7EgULRmunpA1Bkgk/1NUdvmblwatDqxdNptyerK77ylwZ+dC6ee4XUcb
X-Gm-Gg: AZFdTZc1JKdwypHhyldsD5LtjjnK/NBIdT2yJD/onHn/MKm5DKPLRmLVFekmaI4rvqq
	/yV1eNF8iR9x4voRt2/VS7RYJ63jWVjzsF/I73/zyeUU+R5vprUgfInDe7H/sH79O5chgV087MH
	g81r4qVGX6B4pwCG3atLlqlISGQSY8NcImNb1gvlLvc+weKrXXP+Fz4Z7/dc1w4W0QGHI/XdgKe
	nM0ig+qIwDRc8gWJMH/HJeKyU3Z3ievf4tJhnxfDmCW3yjOPDYFUainuKpF/bYyl1JSUfPRiHQC
	v1dQlSkO70ZrWbA98c2WaDX+tUcTRmGoXXHbpdDZCG70HVvH9QuyRDT+LW0Efk66/mYAWtKPxcP
	W7nhLpjHXFjzTThYRWRUI+nOB5w/WUuLw1UiAXg66YEQdFbYt0jyhLX22U57hAfmknwgR0Cf4gI
	G4oSIbfGuPeOcLs+JbmsP12ShFmeHdEQM3OuDR4dXFPuCr8MdlzTqNG1EPTOE/BGJoL6U1FMd8r
	iO6CnZVk1x9LUpXlTi7hQWmI+qeCUIpEXlDx71OSUoGb4p+iOrO+rKhgc1JHy4sRQsOMP4Mzsbi
	FTWFiSQ/WT5d0n7S5fVMHtLOkFWm
X-Received: by 2002:a17:902:ea01:b0:2e4:b37a:d577 with SMTP id d9443c01a7336-2f1ba1e4332mr21589685ad.43.1796397115939;
        Fri, 04 Dec 2026 07:11:55 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7964777sm14078995ad.67.2026.12.04.07.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:55 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v7 0/2] vsock/virtio: reduce RX per-packet socket overhead
Date: Fri,  4 Dec 2026 15:11:01 +0000
Message-ID: <20261204151103.113676-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series reduces per-packet socket overhead in the virtio-vsock RX
worker.

Patch 1 separates socket lookup from processing under the socket lock.

Patch 2 retains one socket lookup reference and socket lock across a
bounded run of established STREAM/RW packets for the same socket.

Performance:

The measurements below cover both patches. Throughput uses vsock_perf as
the host sender and a custom single-threaded blocking receiver in the
Guest, with the receiver on CPU0 and the virtio-vsock IRQ/RX worker on
CPU1. Each row has 16 accepted, balanced AB/BA pairs and a fresh Guest per
state. The fixed-syscall campaign was collected separately; each table
compares paired baseline and series runs from its own campaign. The host
uses vhost-vsock.

Accepted runs also passed byte-integrity, CPU-affinity/migration,
IRQ-activity, host/Guest steal, I/O-wait and swap, sentinel,
kernel-diagnostic, and applicable perf-validity checks.

End-to-end RX throughput
(64K Guest recv() size, SO_RCVLOWAT=1; Gbit/s):

  payload  baseline RX  series RX  throughput change (95% CI)
           (Gbit/s)     (Gbit/s)
  64B          0.1212      0.2555  +110.81% [+106.99%, +114.70%]
  256B         0.5551      1.0212  +83.95% [+79.94%, +88.06%]
  512B         1.0568      1.8761  +77.53% [+73.02%, +82.15%]
  1K           1.9260      3.1453  +63.31% [+58.58%, +68.17%]
  4K           3.9497      7.5715  +91.70% [+86.36%, +97.19%]
  8K           4.8355      8.0738  +66.97% [+62.71%, +71.33%]
  16K          5.4708      8.0804  +47.70% [+44.61%, +50.86%]
  64K          5.8880      8.2147  +39.52% [+35.87%, +43.26%]

Fixed-syscall stress test
(receiver recv() size = sender write size; Gbit/s):

  payload  baseline RX  series RX  throughput change (95% CI)
           (Gbit/s)     (Gbit/s)
  64B          0.1435      0.2750  +91.60% [+82.19%, +101.50%]
       recv() calls (baseline/series): 1048577/1048577
  256B         0.4218      0.9659  +129.00% [+110.65%, +148.95%]
       recv() calls (baseline/series): 1048577/1048577
  512B         0.8062      1.6979  +110.60% [+94.49%, +128.04%]
       recv() calls (baseline/series): 1048577/1048577
  1K           1.5116      2.9585  +95.72% [+85.22%, +106.82%]
       recv() calls (baseline/series): 1048577/1048577
  4K           3.0190      6.3147  +109.16% [+99.17%, +119.66%]
       recv() calls (baseline/series): 537756/525298
  8K           4.0434      7.3899  +82.76% [+75.28%, +90.56%]
       recv() calls (baseline/series): 276505/263947
  16K          4.9556      8.2543  +66.56% [+61.89%, +71.38%]
       recv() calls (baseline/series): 147233/132504
  64K          5.8581      8.2548  +40.91% [+36.91%, +45.03%]
       recv() calls (baseline/series): 50990/33103

Request-response latency
(ping-pong RTT, 10,000 requests per state):

  payload  baseline mean RTT  series mean RTT  change (95% CI)
           (us)               (us)
  64B               121.067           120.977  -0.07% [-2.45%, +2.36%]
  256B              120.733           120.809  +0.06% [-1.69%, +1.85%]
  4K                123.161           121.525  -1.33% [-2.87%, +0.24%]

---
Compared with v5, the performance suite was rerun with stricter validity
gates, including host/Guest scheduling, steal, I/O-wait and swap
monitoring, plus QEMU affinity and migration checks. Runs affected by these
sources of noise were rejected, so the current results better isolate the
RX batching improvement.

v7:
  - remove the redundant buf_used + len batch eligibility check and the
    now-unused len arguments
  - drop the 64K byte cap and virtio_transport_rx_batch_can_add();
    the packet count advances by one per packet, so the post-processing
    check ends the batch at 64
  - remove the sk_prot and psock eligibility checks left over from the
    notification-deferral patches, along with the associated single-packet
    fallback branch
  - restore the original trace_virtio_transport_recv_pkt() signature now
    that the batching path adds only one call site
  - rerun 4K, 8K, 16K and 64K throughput tests after dropping the byte cap;
    end-to-end RX exceeded the v6 byte-capped results at every size, while
    fixed-syscall RX exceeded them at 8K-64K and was 0.34% lower at 4K
v6: https://lore.kernel.org/netdev/20261127062700.29387-1-physicalmtea@gmail.com/
  - keep patch 1 unchanged apart from Stefano's blank-line nit, and add his
    Reviewed-by tag
  - drop the metadata-budget helper and the rx_buf_full() batch boundary
  - apply Bobby's receive tracepoint refactor in the batching patch
  - remove the locked helper's batch-specific parameters; return packet
    validation status and keep the continuation check in the batch caller
  - keep sockmap eligibility checks at packet boundaries without taking
    sk_callback_lock
  - move notification coalescing and deferral to a separate follow-up
    series
  - update the performance measurements and add fixed-syscall stress results
v5: https://lore.kernel.org/netdev/20261103041134.33310-1-physicalmtea@gmail.com/

Jia Jia (2):
  vsock/virtio: split socket lookup from locked RX processing
  vsock/virtio: amortize RX socket locking for stream packets

 include/linux/virtio_vsock.h            |  22 ++
 net/vmw_vsock/virtio_transport.c        |   7 +-
 net/vmw_vsock/virtio_transport_common.c | 310 ++++++++++++++++++++----
 3 files changed, 285 insertions(+), 54 deletions(-)


base-commit: 8df0638138d3e0344fd1fb36cf2d1ca1cf5028f0
-- 
2.53.0
