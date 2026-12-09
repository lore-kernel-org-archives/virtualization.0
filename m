Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834488;
	b=sTplucFIKB2obXdqAMolDsLmVSre1NiZh/TNfs60skoTwsWY/Zbpnx9oToYNUkgRJloi
	 rn8ioyYh4EBw7t0JoUdWwKnw+BAqnhdSqDx8edg9lbr3cbK6R11KBUN3xAZMHW798nWsD
	 /QhNLxxD7AngYrJVsUICud1lHQARGMvvGorSHO1nJW3SU07dklNXYGfUaj63NQre1LsIU
	 zcbWje2aOtUcdV8LNd9cCAPo3IMDd7m/6cR4emCC6kdatcCTGOn2+Y2MI2sY6luFTRB4E
	 hxZBPORU843Cw3RQic5o3qUlfoELB6txqi8mq+gjHs2kGaoThc06jYEnYzWLFgFp1AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834488;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=PBVv+0YkLsaMC0Y9cSAVFLV7mKpSDW6OIjtEmxKFXN8=;
	b=Te6Obg1xcRYirWgjlIQntGSrCheuFZ3csYoYWCbH2/42o3c6ehdq0Hn3GoyZY+nazf55
	 AxQmqrjM1VsWmdDVpcduYH2Ba1YEMg18G/eJ+FRBZQE8eM39tkHDlOg//viMw9rsgJExo
	 C0pQRAGMbwXru3gJzZ8nBWK0IGMR4PxqJRy+8NQS8zvtsw0c8tBvpcxvxD1GpBV26M3GR
	 A+sgF9om5/J+lm0z5BGgNN+006BzCMUaZgMB+4a4FWO6eQYHyn2f4uG5DYGbl8gyjReXE
	 u2K4psFMzH1mdJsBClrqbb9Gxb9r/D/SouO5XROXK8e2WYGrwGK45b2VzDGUTJ4rEFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hC74kTUm;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B994E60A3815
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 16:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B994E60A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hC74kTUm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834487;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PBVv+0YkLsaMC0Y9cSAVFLV7mKpSDW6OIjtEmxKFXN8=;
	b=hC74kTUmQMhlbzZvNWiRqnZExWPG8mHo+xuHNL6r9NAfm5hvgFAvi/+FipFatx9bizxUEK
	bhz8nASTt3dMglsqRic4S2/dzFi3BRb+VX88Uh+SAr9J4d4Bj43XsHL44ak6uOAFRDJloy
	uttNYJd4S0GACd8H+mKgzMsIMTmR3ns=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-428-7RyjKSQ1OgWLUxnyWwWZEg-1; Wed,
 9 Dec 2026 16:41:20 +0000
X-MC-Unique: 7RyjKSQ1OgWLUxnyWwWZEg-1
X-Mimecast-MFC-AGG-ID: 7RyjKSQ1OgWLUxnyWwWZEg_1796834479
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D93FC184B80B;
	Wed,  9 Dec 2026 16:41:18 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 227641803A95;
	Wed,  9 Dec 2026 16:41:15 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: Dragos Tatulea DE <dtatulea@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Yongji Xie <xieyongji@bytedance.com>,
	netdev <netdev@vger.kernel.org>,
	virtualization@lists.linux.dev,
	Jason Wang <jasowangio@gmail.com>,
	Maxime Coquelin <mcoqueli@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Subject: [RFC 3/4] virtio_net: request ops lock
Date: Wed,  9 Dec 2026 17:41:03 +0100
Message-ID: <20261209164104.205631-4-eperezma@redhat.com>
In-Reply-To: <20261209164104.205631-1-eperezma@redhat.com>
References: <20261209164104.205631-1-eperezma@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: mEcPiC2OPGgMTugNAoH0I6T0t0Yq3312C5dwCv5UXLM_1796834479
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ethtool operations of virtio_net run with rtnl_lock held, and several
of them send control virtqueue commands that wait for the device
without a timeout. A device that never answers, such as a buggy or
malicious VDUSE userspace process, then holds rtnl_lock forever.

Opt virtio_net into the netdev instance lock, so the core runs all
ethtool ops and most netdev ops under it, and ethtool skips
rtnl_lock for the SET operations the driver does not opt back in.
The VLAN filter ops, ndo_vlan_rx_add_vid and ndo_vlan_rx_kill_vid,
are still called with rtnl_lock only.

The control virtqueue commands that the driver sends on its own, from
the DIM work, the link announce acknowledgment and the queue pairs
restored on resume, were already sent without rtnl_lock.

These stop holding rtnl_lock, as every writer of the state they use
now holds the instance lock, and the control virtqueue is serialized
by cvq_lock:

- Interrupt coalescing (ETHTOOL_OP_NEEDS_RTNL_SCOALESCE): the DIM
  profiles that ethtool updates are protected by the instance lock
  since commit "net: protect DIM profiles with the netdev ops lock",
  and virtio_net now frees them under it. The coalescing parameters
  are also written by ring resizing and probe, and the commands are
  serialized with the DIM work by the queue dim_lock.
- Link settings (ETHTOOL_OP_NEEDS_RTNL_LINKSETTINGS): they only store
  and read vi->speed and vi->duplex.
- RSS and hash fields (ETHTOOL_OP_NEEDS_RTNL_RSS): the RSS state is
  also updated by set_channels, XDP setup, ndo_set_features, probe and
  restore, all under the instance lock now.
- Ring resizing (ETHTOOL_OP_NEEDS_RTNL_SRINGPARAM): it only pauses,
  resizes and resumes queues, as open, close and XDP setup do, and
  does not change their number.
- get_link (ETHTOOL_OP_NEEDS_RTNL_GLINK): it only reads the carrier.
- Without an ETHTOOL_OP_NEEDS_RTNL_ bit, so the driver cannot keep
  rtnl_lock for them: the other GET operations, per queue coalescing
  (serialized by the queue dim_lock), the netdev netlink queue
  statistics and the rx mode callback, which only schedules
  rx_mode_work, and that work takes rtnl_lock itself.

set_channels keeps rtnl_lock (ETHTOOL_OP_NEEDS_RTNL_SCHANNELS), as
netif_set_real_num_tx_queues() updates the qdisc layer under it. So do
XDP, features and the operations of do_setlink like MAC address
changes, which needs changes to the core as it calls them under
rtnl_lock for now.

So not all control virtqueue commands that ethtool handles are sent
without rtnl_lock yet. The ones moved out here can still get stuck on
an unresponsive device while holding the instance lock, and
operations on that device that take both locks, like do_setlink or
XDP setup, then wait for it with rtnl_lock held.

Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
Co-Authored-By: Claude:claude-opus-5-5 <noreply@anthropic.com>
---
For reference, and for my future self, this is the test plan I followed
here:
Kernel: built with PROVE_LOCKING, PROVE_RCU, KASAN, DEBUG_ATOMIC_SLEEP,
DETECT_HUNG_TASK, DEBUG_NET, XDP_SOCKETS, BPF_SYSCALL, PM_SLEEP,
VLAN_8021Q.

Print CVQ class.cmd values on each issued command with
lockdep_rtnl_is_held() and lockdep_is_held(&vi->dev->lock):
("cvq <class>.<cmd> rtnl=<0|1> inst=<0|1>"):
 0.0 RX_PROMISC          0.1 RX_ALLMULTI
 1.0 MAC_TABLE_SET       1.1 MAC_ADDR_SET
 2.0 VLAN_ADD            2.1 VLAN_DEL
 3.0 ANNOUNCE_ACK
 4.0 MQ_VQ_PAIRS_SET     4.1 MQ_RSS_CONFIG     4.2 MQ_HASH_CONFIG
 5.0 GUEST_OFFLOADS_SET
 6.0 NOTF_COAL_TX_SET    6.1 NOTF_COAL_RX_SET  6.2 NOTF_COAL_VQ_SET
 8.0 STATS_QUERY         8.1 STATS_GET

The instrumentation also WARNs if 6.x, 3.0 or 8.1 is sent with
rtnl_lock held.

NOT TESTED: the emulated QEMU virtio-net device does not support:
- Device statistics (VIRTIO_NET_F_DEVICE_STATS, bit 50): STATS_QUERY
  (8.0) and STATS_GET (8.1) are never sent; steps 3.6 and 3.7 run but
  cannot show the expected cvq lines.
- Per queue coalescing through ethtool --per-queue (step 3.2), as the
  device does not offer VIRTIO_NET_F_VQ_NOTF_COAL (bit 52).
- TX ring resizing: only the RX ring is resized (steps 3.3, 6.2, 7.1).

0. Host setup
-------------
0.1 sudo ip tuntap add dev tap0 mode tap multi_queue user $USER
0.2 sudo ip addr add 192.0.2.1/24 dev tap0
0.3 sudo ip link set tap0 up
0.4 iperf3 -s -D   (server for the traffic steps)

1. Boot
-------
1.1 vng -r arch/x86/boot/bzImage --verbose --append "loglevel=8 net.ifnames=0" \\
      --qemu-opts "-netdev tap,id=n1,ifname=tap0,script=no,downscript=no,queues=4,vhost=off \\
      -device virtio-net-pci,netdev=n1,mq=on,vectors=10,rx_queue_size=1024,ctrl_vq=on,ctrl_rx=on,ctrl_vlan=on,ctrl_mac_addr=on,ctrl_guest_offloads=on,guest_announce=on,rss=on,hash=on \\
      -qmp unix:/tmp/qmp.sock,server,nowait -monitor unix:/tmp/mon.sock,server,nowait"
    Expected at probe: 4.0 or 4.1 with rtnl=1 inst=1. No WARN, lockdep,
    RCU or KASAN splat.

2. Guest setup
--------------
2.1 ip addr add 192.0.2.2/24 dev eth0; ip link set eth0 up
2.2 awk -v bits='2:CTRL_GUEST_OFFLOADS 17:CTRL_VQ 18:CTRL_RX 19:CTRL_VLAN
        21:GUEST_ANNOUNCE 22:MQ 23:CTRL_MAC_ADDR 50:DEVICE_STATS
        52:VQ_NOTF_COAL 53:NOTF_COAL 57:HASH_REPORT 60:RSS' '
      { n = split(bits, b, /[ \\n]+/)
        for (i = 1; i <= n; i++) {
          split(b[i], f, ":")
          printf "%-20s bit %2d: %s\\n", f[2], f[1], substr($0, f[1] + 1, 1)
        } }' /sys/class/net/eth0/device/features
    Expected: 1 for every feature enabled on the QEMU command line.
    DEVICE_STATS (50) and VQ_NOTF_COAL (52) are 0 with the emulated
    device (see NOT TESTED).
2.3 ping -c 3 192.0.2.1
2.4 ethtool -K eth0 rxhash on; ethtool -k eth0 | grep receive-hashing
    Receive hashing is off after probe (only in hw_features), and the
    hash field changes of 3.5 are only sent to the device with it on.
    Expected: "receive-hashing: on", cvq 4.1 rtnl=1 inst=1
    (ndo_set_features).

3. Commands moved out of rtnl by this series (expect rtnl=0 inst=1)
-------------------------------------------------------------------
3.1 ethtool -C eth0 rx-usecs 50 rx-frames 32 tx-usecs 50 tx-frames 32
    Expected: cvq 6.0 rtnl=0 inst=1, cvq 6.1 rtnl=0 inst=1
3.2 ethtool --per-queue eth0 queue_mask 0x1 --coalesce rx-usecs 30 tx-usecs 30
    Expected: cvq 6.2 rtnl=0 inst=1. NOT TESTED: not supported by the
    emulated device.
3.3 ethtool -g eth0   (RX pre-set maximum must be 1024, see 1.1)
    ethtool -G eth0 rx 1024; ethtool -G eth0 rx 128
    Expected: cvq 6.2 rtnl=0 inst=1 (coalescing reapplied, per queue)
3.4 ethtool -X eth0 equal 2; ethtool -X eth0 default
    Expected: cvq 4.1 rtnl=0 inst=1, twice. The default table must be
    restored, or ethtool -L in 4.1 refuses to reduce the channels below
    the queues used by the indirection table.
3.5 ethtool -n eth0 rx-flow-hash udp4   (shows the current fields)
    for t in tcp4 udp4 tcp6 udp6; do
      ethtool -N eth0 rx-flow-hash $t sd
      ethtool -N eth0 rx-flow-hash $t sdfn
    done
    Expected: one cvq 4.1 rtnl=0 inst=1 (4.2 with only hash reporting)
    per command that changes the hash types, so 8 lines as all four flow
    types start as sdfn. A command that sets the current value is
    skipped by the ethtool core and sends nothing. If a flow type returns
    -EINVAL the device does not support that hash type; skip it.
3.6 ethtool -S eth0
    Expected: cvq 8.1 rtnl=0 inst=1. NOT TESTED: no DEVICE_STATS on
    the emulated device, only the driver counters are printed.
3.7 tools/net/ynl/pyynl/cli.py --family netdev --dump qstats-get \\
      --json '{"scope": "queue"}'
    Expected: cvq 8.1 rtnl=0 inst=1. NOT TESTED: same reason as 3.6.
3.8 ethtool -s eth0 speed 10000 duplex full; ethtool eth0
    Expected: no CVQ command, no splat

4. Commands still sent with rtnl (expect rtnl=1)
------------------------------------------------
4.1 ethtool -L eth0 combined 1; ethtool -L eth0 combined 4
    Expected: cvq 4.0 or 4.1 rtnl=1 inst=1
4.2 ethtool -K eth0 rxhash off; ethtool -K eth0 rxhash on
    Expected: cvq 4.1 rtnl=1 inst=1, twice
4.3 ethtool -K eth0 rx-gro-hw off; ethtool -K eth0 rx-gro-hw on
    Expected: cvq 5.0 rtnl=1 inst=1
4.4 ip link set dev eth0 address 52:54:00:12:34:99
    Expected: cvq 1.1 rtnl=1 inst=1
4.5 ip link set eth0 promisc on; ip link set eth0 promisc off
    ip link set eth0 allmulticast on; ip link set eth0 allmulticast off
    ip maddr add 01:00:5e:00:00:42 dev eth0; ip maddr del 01:00:5e:00:00:42 dev eth0
    bridge fdb add 02:11:22:33:44:55 dev eth0 self
    Expected: cvq 0.0, 0.1, 1.0 rtnl=1 inst=0 (rx_mode_work)
    Check: QMP query-rx-filter shows the promisc/allmulti/multicast state:
      echo '{"execute":"qmp_capabilities"}{"execute":"query-rx-filter"}' \\
        | socat - unix-connect:/tmp/qmp.sock
4.6 ip link add link eth0 name eth0.10 type vlan id 10; ip link del eth0.10
    Expected: cvq 2.0, 2.1 rtnl=1 inst=0 (needs CONFIG_VLAN_8021Q and
    ctrl_vlan=on)
4.7 ip link set eth0 xdpdrv obj /home/eperezma/git/linux/cvq_timeout/xdp-test/xdp_pass.o sec xdp
    ip -d link show eth0 | grep -i xdp; ping -c 3 192.0.2.1
    ip link set eth0 xdpdrv off
    (xdp_pass.c: SEC("xdp") program returning XDP_PASS, built with
     clang -O2 -g -target bpf -c xdp_pass.c -o xdp_pass.o)
    Expected: cvq 4.1 / 5.0 rtnl=1 inst=1; with "combined 4" the driver
    prints "XDP request N queues but max is 4" and uses locked tx mode.

5. Commands the driver sends on its own
---------------------------------------
5.1 ethtool -C eth0 adaptive-rx on; iperf3 -c 192.0.2.1 -t 20
    ethtool -C eth0 adaptive-rx off
    Expected: cvq 6.2 rtnl=0 inst=0 during the traffic (DIM work)
5.2 On the host: echo announce_self | socat - unix-connect:/tmp/mon.sock
    Expected: cvq 3.0 rtnl=0 inst=0
5.3 rtcwake -m freeze -s 5; ping -c 3 192.0.2.1
    Expected: cvq 4.0 rtnl=0 inst=1 on resume, then the rx mode replay
    (0.0, 0.1, 1.0 rtnl=1 inst=0); traffic works after.
    Note: with vng the system suspend is aborted by virtio-fs
    (-EOPNOTSUPP, "suspend/resume not yet supported"), but virtio_net is
    frozen and restored before the abort, so its paths still run.

6. Lock sensitive paths without CVQ commands
--------------------------------------------
6.1 ip link set eth0 down; ip link set eth0 up
6.2 ethtool -G eth0 rx 1024; ethtool -G eth0 rx 128
    ip link set eth0 down
    ethtool -G eth0 rx 1024; ethtool -G eth0 rx 128
    ip link set eth0 up
6.3 iperf3 -c 192.0.2.1 -t 30 &
    ip link set eth0 xdpdrv obj /home/eperezma/git/linux/cvq_timeout/xdp-test/xdp_pass.o sec xdp
    ip link set eth0 xdpdrv off
    wait
6.4 XSK pool bind on one queue (e.g. xdpsock -i eth0 -q 0 -r, or xdp-tools)
6.5 ethtool eth0; ethtool -g -l -c -x -i -k eth0;
    ethtool -n eth0 rx-flow-hash tcp4

7. Concurrency stress (a few minutes each, check dmesg afterwards)
-----------------------------------------------------------------
7.1 while :; do ethtool -C eth0 rx-usecs 10; ethtool -C eth0 rx-usecs 60; done &
    while :; do ip link set eth0 down; ip link set eth0 up; done &
    while :; do ethtool -G eth0 rx 1024; ethtool -G eth0 rx 128; done &
    while :; do ethtool -L eth0 combined 1; ethtool -L eth0 combined 4; done &
    sleep 300; kill %1 %2 %3 %4; ip link set eth0 up
7.2 while :; do ethtool -N eth0 rx-flow-hash tcp4 sd; ethtool -N eth0 rx-flow-hash tcp4 sdfn; done &
    while :; do ethtool -X eth0 equal 1; ethtool -X eth0 equal 2; done &
    while :; do ethtool -K eth0 rxhash off; ethtool -K eth0 rxhash on; done &
    while :; do ethtool -L eth0 combined 2; ethtool -L eth0 combined 4; done &
    sleep 300; kill %1 %2 %3 %4
    ethtool -X eth0 default; ethtool -K eth0 rxhash on; ethtool -L eth0 combined 4
    The -X and -L loops race, so occasional "too low for existing
    indirection table" or "Invalid argument" errors from them are
    expected; only dmesg matters here.
7.3 while :; do ip maddr add 01:00:5e:00:00:42 dev eth0; ip maddr del 01:00:5e:00:00:42 dev eth0; done &
    while :; do ip link set eth0 promisc on; ip link set eth0 promisc off; done &
    while :; do ethtool -C eth0 rx-usecs 10; ethtool -C eth0 rx-usecs 60; done &
    sleep 300; kill %1 %2 %3; ip link set eth0 promisc off
7.4 ethtool -C eth0 adaptive-rx on
    iperf3 -c 192.0.2.1 -t 300 &
    while :; do ethtool -C eth0 adaptive-rx off; ethtool -C eth0 adaptive-rx on; done &
    sleep 300; kill %2; wait; ethtool -C eth0 adaptive-rx off

8. Driver unbind and bind (last: the netdev is recreated with defaults)
-----------------------------------------------------------------------
8.1 d=$(basename /sys/bus/virtio/drivers/virtio_net/virtio*)
    echo $d > /sys/bus/virtio/drivers/virtio_net/unbind
    echo $d > /sys/bus/virtio/drivers/virtio_net/bind
    Expected: probe commands with rtnl=1 inst=1, as in 1.1; no splat
8.2 Repeat 2.1 and 2.4 (IP address and receive hashing are lost)
    Expected: as in 2.1 and 2.4; ping works
8.3 Coalescing with DIM profiles while unbinding and binding the driver
    (ethtool -C eth0 rx-profile ... in a loop, plus 8.1 in a loop).
    Note: A KASAN report here is the known existing race in virtnet_remove()
    (DIM profiles freed before unregister_netdev()), not a regression.
---
 drivers/net/virtio_net.c | 30 +++++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index cbf88284a116..ccd8566363fc 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -2819,7 +2819,7 @@ static void skb_recv_done(struct virtqueue *rvq)
 static void virtnet_napi_do_enable(struct virtqueue *vq,
 				   struct napi_struct *napi)
 {
-	napi_enable(napi);
+	napi_enable_locked(napi);
 
 	/* If all buffers were filled by other side before we napi_enabled, we
 	 * won't get another interrupt, so process any outstanding packets now.
@@ -2868,7 +2868,7 @@ static void virtnet_napi_tx_disable(struct send_queue *sq)
 
 	if (napi->weight) {
 		netif_queue_set_napi(vi->dev, qidx, NETDEV_QUEUE_TYPE_TX, NULL);
-		napi_disable(napi);
+		napi_disable_locked(napi);
 	}
 }
 
@@ -2879,7 +2879,7 @@ static void virtnet_napi_disable(struct receive_queue *rq)
 	int qidx = vq2rxq(rq->vq);
 
 	netif_queue_set_napi(vi->dev, qidx, NETDEV_QUEUE_TYPE_RX, NULL);
-	napi_disable(napi);
+	napi_disable_locked(napi);
 }
 
 static int virtnet_receive_xsk_bufs(struct virtnet_info *vi,
@@ -5636,6 +5636,7 @@ static u32 virtnet_get_rx_ring_count(struct net_device *dev)
 static const struct ethtool_ops virtnet_ethtool_ops = {
 	.supported_coalesce_params = ETHTOOL_COALESCE_MAX_FRAMES |
 		ETHTOOL_COALESCE_USECS | ETHTOOL_COALESCE_USE_ADAPTIVE_RX,
+	.op_needs_rtnl = ETHTOOL_OP_NEEDS_RTNL_SCHANNELS,
 	.get_drvinfo = virtnet_get_drvinfo,
 	.get_link = ethtool_op_get_link,
 	.get_ringparam = virtnet_get_ringparam,
@@ -5767,7 +5768,9 @@ static void virtnet_freeze_down(struct virtio_device *vdev)
 
 	if (netif_running(vi->dev)) {
 		rtnl_lock();
+		netdev_lock(vi->dev);
 		virtnet_close(vi->dev);
+		netdev_unlock(vi->dev);
 		rtnl_unlock();
 	}
 
@@ -5795,7 +5798,9 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	if (netif_running(vi->dev)) {
 		rtnl_lock();
+		netdev_lock(vi->dev);
 		err = virtnet_open(vi->dev);
+		netdev_unlock(vi->dev);
 		rtnl_unlock();
 		if (err)
 			goto err_destroy_pools;
@@ -6132,9 +6137,9 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 				virtnet_clear_guest_offloads(vi);
 		}
 		if (!old_prog)
-			xdp_features_set_redirect_target(dev, true);
+			xdp_features_set_redirect_target_locked(dev, true);
 	} else {
-		xdp_features_clear_redirect_target(dev);
+		xdp_features_clear_redirect_target_locked(dev);
 		vi->xdp_enabled = false;
 	}
 
@@ -6269,9 +6274,9 @@ static void virtnet_free_irq_moder(struct virtnet_info *vi)
 	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_VQ_NOTF_COAL))
 		return;
 
-	rtnl_lock();
+	netdev_lock(vi->dev);
 	net_dim_free_irq_moder(vi->dev);
-	rtnl_unlock();
+	netdev_unlock(vi->dev);
 }
 
 static netdev_features_t virtnet_features_check(struct sk_buff *skb,
@@ -6816,6 +6821,7 @@ static int virtnet_probe(struct virtio_device *vdev)
 			   IFF_TX_SKB_NO_LINEAR;
 	dev->netdev_ops = &virtnet_netdev;
 	dev->stat_ops = &virtnet_stat_ops;
+	dev->request_ops_lock = true;
 	dev->features = NETIF_F_HIGHDMA;
 
 	dev->ethtool_ops = &virtnet_ethtool_ops;
@@ -7084,6 +7090,9 @@ static int virtnet_probe(struct virtio_device *vdev)
 		goto free_failover;
 	}
 
+	/* The device is visible now, serialize with ops that skip rtnl */
+	netdev_lock(dev);
+
 	/* Disable config change notification until ndo_open. */
 	virtio_config_driver_disable(vi->vdev);
 
@@ -7112,6 +7121,7 @@ static int virtnet_probe(struct virtio_device *vdev)
 		if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
 					  VIRTIO_NET_CTRL_MAC_ADDR_SET, &sg)) {
 			pr_debug("virtio_net: setting MAC address failed\n");
+			netdev_unlock(dev);
 			rtnl_unlock();
 			err = -EINVAL;
 			goto free_unregister_netdev;
@@ -7125,6 +7135,7 @@ static int virtnet_probe(struct virtio_device *vdev)
 
 		stats_cap = kzalloc_obj(*stats_cap);
 		if (!stats_cap) {
+			netdev_unlock(dev);
 			rtnl_unlock();
 			err = -ENOMEM;
 			goto free_unregister_netdev;
@@ -7136,6 +7147,7 @@ static int virtnet_probe(struct virtio_device *vdev)
 						VIRTIO_NET_CTRL_STATS_QUERY,
 						NULL, &sg)) {
 			pr_debug("virtio_net: fail to get stats capability\n");
+			netdev_unlock(dev);
 			rtnl_unlock();
 			err = -EINVAL;
 			goto free_unregister_netdev;
@@ -7156,6 +7168,7 @@ static int virtnet_probe(struct virtio_device *vdev)
 		netif_carrier_on(dev);
 	}
 
+	netdev_unlock(dev);
 	rtnl_unlock();
 
 	err = virtnet_cpu_notif_add(vi);
@@ -7249,7 +7262,10 @@ static __maybe_unused int virtnet_restore(struct virtio_device *vdev)
 	err = virtnet_restore_up(vdev);
 	if (err)
 		return err;
+
+	netdev_lock(vi->dev);
 	virtnet_set_queues(vi, vi->curr_queue_pairs);
+	netdev_unlock(vi->dev);
 
 	err = virtnet_cpu_notif_add(vi);
 	if (err) {
-- 
2.56.1

