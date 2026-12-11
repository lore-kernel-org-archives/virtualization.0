Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957863;
	b=db/7PSPH3ahj/hujNu3yWrgNHqp0LCHZYCsJo2TdXtQeVrQJ9jw77PLgW8+m7au28ZY6
	 7k8JaOgWQU0IJWcZ3r3eaAUsCWwFseJdYZnJthMazgK07xzUZ2RucX5mOulYPY30rRzTf
	 1XWI9NxHb5EiMA2NBJ7X218R1phyiFwjVD/rjWIWqo59hC0VEQY+6GbAEKA6Z9KvCQhV4
	 /2e/9gJPPEDBLPZA+Mf6gOd382rWB5pQrWGzIRo1xuHiMMvZq0qc/E+fRMCviLk1i6oTK
	 fnZt4iPUgSfLKkWatbUnp56S0Cz1SYauwYqqX9obmwVE81Pcydrfgr8t1V720DOIORQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C0sE2xkVN+GlroNxSJnfhfbFFX+8RGwNI2fEoJzR9t8=;
	b=po96Qi4+/aRLSNKgD4irOQmOalJyhXL8rJKtwabjfECvMMHOaUPu8nGLiwjxCViY8NkR
	 FoMRA5fH5oxLtY60QMe+vV8izteMIK8NiY4eTcpfNCp4J8q9PbFK1y/q1vIvMRRAe89ox
	 KrN9ir96gNtcvA5GQ9b8BrgXcyuIoyWZKuenbG1bSnlkQPfxc7LhTwfCAFrvT0VBzuX98
	 jOVOZ6dPtelTKSl8iULTVao4ppagCz0nfziXuF5BLEYfGKkQsSnpmBEROhaUGU0zIsqig
	 STxdz4DHrx3/jNxop4IyS6LEO7JKMtLpJSdWbRvW2ay/cqVftNIftpxLYnsHWU7319A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oXZ/TjzJ";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2626D606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2626D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXZ/TjzJ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389b2887035so454504eec.1
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 18:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957862; x=1797562662; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C0sE2xkVN+GlroNxSJnfhfbFFX+8RGwNI2fEoJzR9t8=;
        b=oXZ/TjzJxRmEwCDuEdP3EjhzKvLEnQlYmjK3Nf6ZzCjnfrPUBw95QN0TpemsPJo5oO
         xZboNdXx/tWhIDv8O7rZe4yMo1FTH3ErZG8863mFiWsog/uCI8zfesScupQBbtXrBf+B
         ob1C9Jxe1QI3HwGiX7fb0AiukAHkZrZZb7kgFH32U92x2iKRaejLP9Rg6SphkgmSKfJk
         c6sV1s4VL2WY8ODAA1QhTROPwYx65Ui2YF2XoC3K65IAwMmau1jjeK6AgG8LGnC4FNrJ
         6ZzVPEh3EBdU5rzWEJPcSMtKDvS/JL1MfNzeK8cz1MWt9gcW1igiB2SqsMafBI4fVdNn
         FG/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957862; x=1797562662;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0sE2xkVN+GlroNxSJnfhfbFFX+8RGwNI2fEoJzR9t8=;
        b=Dm8pvFxSGM56+KNOD/DVE+/ars00L/D6xCWH7EUZmgmMxmxh4Y4ME64hIDBC17uSig
         0t3ZtXRLj+FY1HvvjqnQGFZcMU5MVph9M0EMlQRunECwTGBdGI9wk+Nd3QDA/UTh/0RD
         T/RtbWz4Bidg9ZuHDtNORiut7apVlXt/ZCPl5KftVCJi8jEwJ+dRKUA9tn2urDtOY9TQ
         bhr0G9sQGz2XgayWpfvFgxahjkXDXned7azlEqe+LUZh9s8DQ0FeU1/TFGHnnIEkWH3T
         TIVUio5uRmyiN+zYis/3JpXrGMMQZMrsn1sv1+XvyaSfgghxL7ieYEawOJEGtNBptiSe
         1o5A==
X-Forwarded-Encrypted: i=1; AL+hErHHPPmIEhcoTJrXplsx1oa/7zg1IH3tWR+Bc1rFuiAuaVPG/2ptBrIMoqaocfgEyiEenugKm2Ry11WTjklLSw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGs9njrc7DwWetWXAoQ1DSjphblD1nCYD8Ppj/EBVauYX0kGB+k
	/wJnEX5GPu2sSsCsWF6ZKuBjsUPIijrMgg45MOf2vMfG91lhtMSj+6tO
X-Gm-Gg: AZFdTZeF3vpFk0axlUd+e5IYNG0f78w8t0dD1H1WQnIpnHvQJlLp4hklOeUHETXDtV0
	klv/x8QzFVYzG0B0uH5qnlGo4kpV8xk85TjMCZxlo8Dyx5ND3OAoQ9ekOxJKtV6nN6m0jYlPUej
	HICZC8hzwNzkPEWc8AU/sjVtEgabCXRRo0YuLMVp9HiG2jxCTqszrVO0GCtik6hMcy8jb8s7aJg
	pNYVGXiPcEVmk/JXbST9/9Qr5g9GQjbDU3LTrTbrg5zCoFox4qLRJQt10YDXd8aHPpoF1SLnsgQ
	MwKVdm7u3ORASbxVR20ugZ4/7+GShtUJRy70Tp8B/nYrLNzNq3E9quLRu4oFyR0RHB9+ij+g+5B
	pPmuyBAT12jaX1X6omLgcSuiUAdRk3J675af6CuhSkopUOa86tU4MQPGhBWDTaIVhFW4f1b1vjG
	dQxK02SE1tdy+IyoqoPGPK1LlajuNe4xzWJNtwuSX2PWeiQi6uLJmgOug80fiIHHBVTdpaegQ+z
	X//PecEB6rxQSNwRb5DZVqXD6KQPqV2uVoR0q29UGGvtOI0G0LDKhUWF3zdnpiyWyu+0QgwwvsC
	xldAi5VHLNTVEfB962Snychw7CWiuEoqnWX1IZOjL1TNuAkNkDs=
X-Received: by 2002:a05:7300:b590:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-389e35d85e4mr985915eec.8.1796957861671;
        Thu, 10 Dec 2026 18:57:41 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm975543eec.13.2026.12.10.18.57.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:57:41 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 0/3] vsock/virtio: reduce RX per-packet socket overhead
Date: Fri, 11 Dec 2026 02:56:52 +0000
Message-ID: <20261211025655.17892-1-physicalmtea@gmail.com>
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

v9:
  - add Bobby's Reviewed-by tags to patches 1 and 2
  - reset the packet count when the batching helper switches sockets
  - drop the stale transport-change wording from patch 3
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
 net/vmw_vsock/virtio_transport.c        |  45 +++++-
 net/vmw_vsock/virtio_transport_common.c | 207 ++++++++++++++++++------
 5 files changed, 218 insertions(+), 61 deletions(-)


base-commit: 8df0638138d3e0344fd1fb36cf2d1ca1cf5028f0
-- 
2.53.0
