Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827977;
	b=FTUoBiGeGpc0l5LhQKUVGrrQv18s/tr7vCKuXMAsBnj3Xwwc0WpUa+jEagiEXM7xKGnc
	 3sPHQrdlfpnxASSM0oJl/S8Eqfxk/F014ZpHlggcDRylnjCM0AfS10pafFJp/dAaCc7QG
	 SZaDXKro7fB6ZvC55GkdGP1Wy8vB3GKFVGOJCFjnQhzNDrLchQzBK3DSLtED9z4CjS2/I
	 /cXZXFX8LHMOQJGL+C0lqKRh/qLLbkUTvmUS0wc+lpnLBkZFvEmUPVkBP6ZDGRrO81XbX
	 RK7816h2QQc8LNiNN8KheEXrBvBqjjpGc22zHLC/zyPAYZaH3jSfYDMmSyuSsL0R9qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1/8IcCK+HHGHvUgjlsiDBDPfh7EzeIpQE32wpP7c884=;
	b=iOV35S8LmWt1DJxkzQ/aZgR7fUikHGE0cba/GJihssifX3NKv40UFJETzogkOB2loAnu
	 g6AMlWZz7ZriLd31/crcSwwOt8OKt9saiUBQmhBhJrw3EtFcGwWEodtUWWR3MLO7PIKzC
	 G8GnRPa3LCVVUpYONcaLSFW8iQVzXRdpnt76vYb8UyhnJqfw/EDZZNoqe/HPGqQBEBOtQ
	 o4FDV/28K5cLP5BtPpSfBptec8te48ZTU7yY3mZAqd5MWj4H+8ThFxo4MNft3jw0cx+ay
	 ZlOheSCQf8uW2nGzwVrjKnmEpPTR1R6/S1s0XVFyt11F/rylQ3Mv8i17ozNgJY0dneQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qIY0QgeU;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D980C606A685
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 14:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D980C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qIY0QgeU
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04fab527eso9653295ad.0
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 06:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827976; x=1797432776; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/8IcCK+HHGHvUgjlsiDBDPfh7EzeIpQE32wpP7c884=;
        b=qIY0QgeU4vVC/ygrHgOvsFxjzU7fzQolMnlp/exWKwNyB0Th4rrA3ENVXPdi1F3qV/
         49Zwoy34i6A4f4XMnxNlQH2DR/rcPZJJCE6v7FsCHES07mvFBJ0j8I8oUhHDE/voXnz2
         ie4Od1XCn/yJP0GMOcsLu4aZaefqLRfpB+kGqjTRAULwVpQAiJzYG7rS5j+xFA6PAXa+
         vndso8goC5uZhDKQTM8DgX18bVRdBZnBZLxnxAf5X3vY4YvPRiVoxAJy20femC833AIH
         MyvyrpO/shd0yDRagYzgkRMQ0eVm4w+zASUmhak3d6lhQ3J76adhPtqVi8eTauCsNcMZ
         1iLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827976; x=1797432776;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/8IcCK+HHGHvUgjlsiDBDPfh7EzeIpQE32wpP7c884=;
        b=tX4ssW6ioCXVvqWzVZvUqwPil6fe/L7QUb1wLdsCcJ/AeUXYBFnwgUefv2ja7Juonn
         zztULl03suLE9IZrDAaqbGRoZSmZZW/y99d+n3aTvKj3zrBmeFUShXYQymZxmAEibCQF
         UiB2pdgBYln7jg7zWEtsLjwvwzIgAEv2M+0E2YoFUgLvU/q/77s7+pQIJNQW8bJ+L3pM
         SbqfZ1jmH6p+B2R1PX09xGaOhuZN2Jfl8pQz1rNKmn6W4P87BxAgk75lhwuj8rCaSvia
         udWu60I6wDOK1968fPj3aWbasqZlciNVn9vy1bGWH1SLLEnVRucndixwJP/l0klSfdpi
         Klqg==
X-Forwarded-Encrypted: i=1; AL+hErGi6SAqbjQ2vn0ItmqCcO4m06zoXMmQ3XLSBusylTwNFoRF28xv9MHvQOHx/Ix3Ys+cAnfXQiqHJ1ApZfw2yg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7stGbU/16Ye3FQdfAYdm6Z2+SNgAYtnbL2e8rROFMoLS+X1NO
	BCtSIZayQADBEY+7pINYY8hVNn/2pUQOXLZuEd2X+L84j1rPu7SnFwJK
X-Gm-Gg: AZFdTZct+86hZgcbNQ2QxY7I29H+xEqESETQ/zrf0YuxOQYz13VXzVuIHPUkkoHHJEe
	rS24O+FAUr1TYjPprBuRuzitKBPnOhjZYrU1lTENg3oRnKIfBF3qvrJg5ob9Ng7SpXni3OsS6b6
	x6BjViq88Vk5yJTwTN1uatEHTHMF+5t/jXwiCEudrb6RP3+lXtybRRYSP/LY+Qoll6q7/TI8msr
	PO8md6ISwvmBQEdscCQZvSoc8VP9ihTK7/r7wFUmZkxJdZRMzLAGBKUGKtCz96bfzxZktQwMkpg
	RwWB2q/WTKYp04zId7UIGEaZ9khsm2ueZSrdlmwo+YbbBzl1kxM/WyYQKHESdcv9Dz724q6PFTl
	Jtu+K8YPdGfxyuZytbLXrdCD1Q1cLAnma6vClInmcJZ3Hkok0ne9jtcYKu5yjuYx6yYFD1ZJaAL
	xh0WauTGf5kHFhNUXhLTca5AOLEjIiSNmYgSqSF2a9ys3Xw44+fQnakYN0jTRUoUKPQ+bQORt7S
	U8hgGlCnknazedrOkio3YAYD5oyih32/ksFfvRb0irhRM5Q4DTRTVCFUpG18+a1DhIzEKK+ayoo
	wJ1sG3yabUHZqUkn/4tDg8JzTZEa
X-Received: by 2002:a17:902:d511:b0:2f0:2361:6da6 with SMTP id d9443c01a7336-2f42c41b49amr33366615ad.26.1796827975559;
        Wed, 09 Dec 2026 06:52:55 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm18220715ad.64.2026.12.09.06.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:52:55 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bobby Eshleman <bobbyeshleman@gmail.com>,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v8 0/3] vsock/virtio: reduce RX per-packet socket overhead
Date: Wed,  9 Dec 2026 14:52:46 +0000
Message-ID: <20261209145249.143330-1-physicalmtea@gmail.com>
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

Patch 2 factors out connected socket matching for reuse by the batching
path.

Patch 3 retains one socket lookup reference and socket lock across a
bounded run of established STREAM/RW packets for the same socket.

Performance:

The measurements below cover both patches in v7. Throughput uses vsock_perf
as the host sender and a custom single-threaded blocking receiver in the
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

v8:
  - keep patch 1 unchanged, including Stefano's Reviewed-by
  - extract vsock_connected_match() in a separate preparation patch, as
    suggested by Bobby
  - use plain socket and packet-count variables and inline the batch
    helpers, following Bobby's draft; move STREAM/RW selection and the
    64-packet limit into the guest RX worker
  - retain the post-processing state check and validation result handling;
    keep packet counting in the guest RX worker
  - rerun I/O throughput and vsock_test on v8; no functional or throughput
    regression observed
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

Jia Jia (3):
  vsock/virtio: split socket lookup from locked RX processing
  vsock: factor out connected socket matching
  vsock/virtio: amortize RX socket locking for stream packets

 include/linux/virtio_vsock.h            |   8 +
 include/net/af_vsock.h                  |  10 ++
 net/vmw_vsock/af_vsock.c                |   9 +-
 net/vmw_vsock/virtio_transport.c        |  40 +++++-
 net/vmw_vsock/virtio_transport_common.c | 207 ++++++++++++++++++------
 5 files changed, 213 insertions(+), 61 deletions(-)


base-commit: 8df0638138d3e0344fd1fb36cf2d1ca1cf5028f0
-- 
2.53.0
