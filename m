Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304900;
	b=Wv6Suy1T22NdqHY6NzdjFrWl/b72VPNQEijhI0VmvKbs9hzsqSUfCbsyaOhruXfjX8zk
	 Ua8+pwcYyIEfk1g0Y606F4Nuqjvtyuj4ovt82yctmGD1peHXcWwju8YMXNtfUNNWqSkz3
	 OpzwbGXrRdO46qimQ5AJI9bPdjNMs7U9k5ge9nh5QfxrS8uQJqCVm0SaXyeoPXIVBP4M/
	 rZ0wdf5f+y3rVxNGB7Wu6k082xdAMtfQHP4jXmMfPNZLVVZ7nrGbV5HsMeg0PSMAXd/lD
	 ji4wYqlkMZFgfCN89M/W9jmIV5e3Cyl+bUiglxpUEPQdwWNQjZn1NVLW1cOmpJKLPkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=7qkxMQWWSNdfU6Q1yEAZ1M6KjguPfJvwCCMutjD6428=;
	b=OGG26mVREtHeIgALbAXFc1Q1FhsO+zXGi2Kd5s1tr9oGOGR5UpDbpQte8REP/9PkCzqr
	 7hLsLLFHEiAHrvFxSz99tf5RrkTGvlZ9VyH3ZrR58ubN67/QLARk1yb/n32doHhVGJdoi
	 IWhzViMOOSco7lTXyfjVV2wAxrDEuMDimDePYLn2m/b87YbJu6rMfN5C+6AJJIsIA1jwt
	 uMBqiz4PyDSnd3s5zv70NP3CSiwFnNk/vvJ6vLrnb5Na7CrsCxASpdVFIiPe8ijHu7dWt
	 vKI+ZTYoAnUYmEpkV9eGn4GlV48de5yeu0tDEPHdQLC0tpBsFrjiewn+8qSF89Dtu+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Ww1fqfNr;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E602606A322
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E602606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Ww1fqfNr
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3Iomp1415852;
	Mon, 14 Dec 2026 19:21:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=7qkxMQWWS
	NdfU6Q1yEAZ1M6KjguPfJvwCCMutjD6428=; b=Ww1fqfNrUQOy/lXEIYnBOT1Du
	BQSFCCmHomc0GnFpoJz303oGtqGae8/EnUSC0xuMn/Y+R3LQUsMVbKHSM8iK//q5
	AKyp86O2fvpgzsSG7es3ParDwFiWe4KatyXiIC68W0aXfKH1CI/UFE60jWl15rm3
	NnIS9wp8j2JMccV4aCk8D4uk6DSsJ9zW77OunjVwTJffoZjxT1LWqLcdFcEgkkk+
	rPi6dI49w4WjnMFOCH7vjsoe5gaZedX0yF+Oc9mQjhEcbLeaazG8XHTDYqulp0H8
	5TZDGKzlTKuiUD+Ftax53TyE4zZ77+ro5UKVmljIwfcG0gmnSbcKCJ/feqlQQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4vgx583-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Mon, 14 Dec 2026 19:21:11 -0800 (PST)
Received: from localhost (2620:10d:c085:208::f) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Tue, 15 Dec
 2026 03:21:09 +0000
From: Bobby Eshleman <bobbyeshleman@meta.com>
Subject: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to a
 network namespace
Date: Mon, 14 Dec 2026 19:20:54 -0800
Message-ID: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABeyIGsC/2XSyW7cMAwG4FcxdB4WFLXPKe8R5KCFSoRi7NZyj
 AkG8+4B3KI17DPx/VzAh+g8N+7iOjzEzGvrbRrFdQiXQeSPOL4ztCKugyAki15JWPuUf8L7J/c
 Fxg4FbazayBKtE5dB/Jq5tvsW+CpGXmDk+yLeLoP4aH2Z5q+t0yq3+hYakI6hqwSEEIJRXnGIP
 r3ceIk/8nTbklbaaTqNtBIg2KBScb4WDnzQ6p+WKM+9FSAkRVq7bG0iddB6pwlPWgMCamfI5Zp
 zzQdt/muJ6qQNIGgvXUghWZv8QdudlmdtAUE55TJr61TGg3Z77U7aAYJjQ8QxlBKON/c7rc57e
 0AwtVZvqCgye/388xYz//5svS1/fyPFzpCn260t1yFmbdGRMVWbarU1OkVXUsyZbK25cCVpnK3
 i7fn8BuW8Z6izAgAA
X-Change-ID: 20260831-vsock-guest-ns-d06af451da67
To: Stefano Garzarella <sgarzare@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet
	<corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Stefan Hajnoczi
	<stefanha@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang
	<jasowangio@gmail.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Shuah Khan
	<shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
        Donald Hunter
	<donald.hunter@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>,
        George Zhang
	<georgezhang@vmware.com>, Andy King <acking@vmware.com>,
        Dmitry Torokhov
	<dtor@vmware.com>,
        Willem de Bruijn <willemb@google.com>,
        Eric Dumazet
	<edumazet@kernel.org>
CC: <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <sargun@sargun.me>, <jlinbox@meta.com>,
        Bobby Eshleman <bobbyeshleman@gmail.com>,
        Bobby Eshleman
	<bobbyeshleman@meta.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX/N9hvUvK6kl5
 lzTx5sQPTg2x322nYoT1x473B73gP6wsWIY4qUGoIYuCU4+qE6yUbIP0OfYldel71Fp1wcKHNIE
 Rzn0HBaByDug8np+GfA5zz/l/lW3SVI=
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b20b227 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22 a=VwQbUJbxAAAA:8
 a=VabnemYjAAAA:8 a=20KFwNOVAAAA:8 a=QBm4-mtn7USwhlcR-0cA:9 a=QEXdDO2ut3YA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMiBTYWx0ZWRfX6+99qBca433I
 hUBey2tTx804a5UXp+aTCQiivSbAxd1rX7qhadubh7rdsalQ5CRBgnuTtltS1HLsVDzRVfTnYEa
 ZREpNp8FnZOaM9pX1wcpj/IreaBwVuxMl9OZ27a5Kh8x+adAHxDeSwWduFwp+P9harLlppreTyW
 XvgGzycT+ZAXBCcWN8lOHpo/xYwTSiS9MXnA982Ng9aqb/sANg3t1bs/fleM58BXgTPLI2J04Lb
 jZNJwvNAehd+N/zIwWrFlo2X1PKcjYro7Z97xqs6RM1CfHykmJQipQG3upP6xgaTD6d04dFhrfe
 ffJ0zrJZgJd9pdClxW5NwURkP1rT7IzdvFg7fncqyWHv6fPsL7wJPN8WTKFW2pNiQxYM2a5qQ0E
 Du+/H/Enyn5VYwc0a4gtzs5vdqH51gEuvE60vmyGFHI6dtbxbKwcPiBWct8s4K7YauBHWAyllaP
 N8mxqfklRuPm2/nY6jA==
X-Proofpoint-GUID: b_NW2GQY0qAkDguhr0UNdRQLUWqJzLpB
X-Proofpoint-ORIG-GUID: b_NW2GQY0qAkDguhr0UNdRQLUWqJzLpB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01

vsock network namespaces let a host put each VM in a namespace of its
own. A guest has no equivalent yet. It has a single G2H device that
cannot be assigned to a network namespace.

This series lets a guest move that device into a network namespace. A
new generic netlink family, "vsock", supports the command
VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
by fd or PID, or else to the namespace the request was sent from. The
namespace's existing ns_mode then decides who may use it: a "global"
namespace shares the device with every other global namespace, and a
"local" namespace keeps the host connection to itself. The device starts
out in the initial namespace, so until the command is issued global
namespaces see no change, and local namespaces still cannot use it.
There is no explicit unassign as assigning the device back to the
initial namespace is equivalent.

The command requires CAP_NET_ADMIN in the initial user namespace, so
that an unprivileged user namespace cannot claim the device.

Connections that can no longer reach the device after a move are reset,
so that a namespace which has lost access cannot keep using a socket it
opened while it still had access. They are reset the same way as when
the device is removed, so to the old namespace a move looks like an
unplug. The assignment holds a reference on the namespace, so deleting
that namespace does not move the device; only another assignment does.

Because a move looks like an unplug, swept sockets share two known
issues with unplug and replug: connect() can fail with ECONNRESET and
leave the socket SS_CONNECTED, and shutdown() and credit updates can
still be sent once the device is reachable again. These will be
addressed in a separate series.

A socket swept while connect() sleeps hits the same connect() vs reset
race as on unplug, which is fixed separately in net. This series builds
and applies without it:
https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/

Transports opt in through a new netns_assign_allow flag. Only
virtio-vsock sets it here, because it is the only guest transport
that I am able to test against.

Based off of Stefano's original series:
https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/

Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
---
Changes in v9:
- Reply to VSOCK_CMD_DEV_NETNS_SET with the target netns's nsid, even if
  the caller cannot reach the device there (Sashiko)
- Document that unregistering the g2h transport also undoes an
  assignment (Sashiko) and skips the CID collision check (Stefano)
- Document that a connect() in progress when the device moves fails with
  ETIMEDOUT rather than being reset (Sashiko)
- Make vsock_find_cid() static, drop an unused include (Stefano)
- Fix the --skip=29 comment again, and narrow the pins_ns_ok description
  to what it checks (Sashiko)
- Match the netlink error in the privilege tests so an unshare or setpriv
  failure cannot pass, and reset the device if an assign succeeds
  (Sashiko)
- Link to v8: https://lore.kernel.org/r/20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com

Changes in v8:
- When the device moves to a netns that can no longer reach it, model
  the behavior after a device unplug instead of a peer RST. This
  simplifies the code by reusing vsock_for_each_connected_socket() and
  dropping the lock_sock() sweep, vsock_g2h_assign_mutex and the
  SOCK_DONE/peer_shutdown/TCP_CLOSING juggling
- Drop cancel_pkt() of swept sockets, so purged skbs no longer leave
  vvs->bytes_unsent elevated (Sashiko)
- Swept sockets now behave as after an unplug: recv() returns -ENOTCONN
  rather than EOF, and SIOCINQ may report bytes that recv() can no longer
  read (fixing that requires recvmsg() to drain regardless of socket
  state)
- Fix stale comments
- Rebased to latest net-next, the tap netns fix is now merged
- Link to v7: https://lore.kernel.org/r/20261117-vsock-guest-ns-v7-0-7e522ea9dd9b@meta.com

Changes in v7:
- Post the tap netns fix separately to net:
  https://lore.kernel.org/all/20261116-vsock-tap-net-v1-1-7e24f45adad3@meta.com/
- Post the connect() fix separately to net:
  https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
- Keep swept sockets in the connected table (Sashiko). Reproduced with
  an ad-hoc Python test, not included as it isn't realy mergeable
- Reply to VSOCK_CMD_DEV_NETNS_SET now that the return is meaningful (Sashiko)
- Fail CID 2 with ENETUNREACH when the g2h device is in another netns,
  instead of falling back to loopback
- Cancel queued packets of reset swept sockets to avoid driving a bunch
  of pkts into the tap device that never actually get sent
- Keep swept sockets readable until drained, so that the behavior is the same
  as for sockets that are actually reset by a peer (and so that SIOCINQ
  doesn't report bytes that are never readable)
- Fix stale docs and comments
- Link to v6: https://lore.kernel.org/r/20261113-vsock-guest-ns-v6-0-3737ce4673c0@meta.com

Changes in v6:
- New patch 1: move vsock_connect_close() out of the netlink patch, since
  it also fixes connect() vs transport reset races (Michal)
- Set swept sockets to TCP_CLOSING instead of TCP_CLOSE, as a peer RST
  does: they were established, and vsock_connect() handles TCP_CLOSING
  as such rather than as a failed connect (Sashiko)
- Accept netns-fd and netns-pid attributes in VSOCK_CMD_DEV_NETNS_SET to
  name the target namespace, and test the netns-pid one (Stephen)
- Check reachability in virtio_transport_send_pkt_info() instead of
  virtio_transport_send_pkt(), so RSTs from
  virtio_transport_reset_no_sock() reach the host after an assign
  (Paolo, Sashiko)
- Revert the v5 change that sent the recv_listen()/recv_connecting()
  RSTs to the netns the packet arrived on; sock_net(sk) works again now
  that those RSTs skip the check
- Export vsock_g2h_reachable_sk() for virtio_transport_send_pkt_info()
- Rewrite the commit message of the virtio patch (Paolo)
- Require setpriv only for the two privilege tests, not every ns_guest_
  test (Sashiko)
- Link to v5: https://lore.kernel.org/r/20261103-vsock-guest-ns-v5-0-48179b9b66b8@meta.com

Changes in v5:
- Rename the uapi header to linux/vsock_netlink.h (Stefano)
- Drop the VSOCK_CMD_DEV_NETNS_SET reply and rely on the netlink ack
  (Stefano)
- Keep vsock_register_mutex static, export vsock_cid_lock() and
  vsock_cid_unlock() for vhost_vsock_set_cid() instead (Stefano)
- Replace vsock_g2h_next_unreachable() with a generic
  vsock_next_connected_socket() next to vsock_for_each_connected_socket(),
  which cannot be reused because the sweep takes lock_sock() (Stefano)
- Use rcu_dereference_protected() in vsock_nl_dev_netns_fill(), drop the
  RCU read lock and allocate the nsid with GFP_KERNEL (Stefano)
- Point to the vsock_g2h_assign_mutex comment for the lock ordering in
  vsock_g2h_net_assign() (Stefano)
- Reverse xmas tree in vsock_dev_do_ioctl() (Stefano)
- Set SOCK_DONE and peer_shutdown on swept sockets, so recv() returns EOF
  and send() fails with -EPIPE/-ECONNRESET instead of -ENOTCONN (Sashiko)
- Only move sock->state back to SS_UNCONNECTED in vsock_connect() if it is
  still SS_CONNECTING, via the new vsock_connect_close(), so a socket
  swept while connect() sleeps cannot be connect()ed again and have
  vsk->trans freed under in-flight skbs (Michal)
- Send the RSTs in virtio_transport_recv_listen() and
  virtio_transport_recv_connecting() to the netns the packet arrived on,
  not the socket's: after an assign the socket's netns may no longer
  reach the device, so the RST would be dropped by the reachability
  check this patch adds to virtio_transport_send_pkt() (Stefano, Sashiko)
- Pick up Stefano's RoBs on patches 2 and 3
- Link to v4: https://lore.kernel.org/r/20261020-vsock-guest-ns-v4-0-047527cfccfc@meta.com

Changes in v4:
- All Sashiko fixes (see individual patch change lists)
- Link to v3: https://lore.kernel.org/r/20261012-vsock-guest-ns-v3-0-b32447c66b23@meta.com

Changes in v3:
- Lots of fixes for race conditions found by local and upstream Sashiko.
  Sorry for the delayed reposting, it took significant time to track
  down and confirm that these were real issues, and come up with a
  decent solution for each...
- Pin the assigned netns instead of returning the device to init_net
  when it is deleted, and refuse an assign that would make the device's
  CID collide with a nested H2G vhost-vsock with the same CID
- Drop the idea of sending RST to the peer from the reset sweep. Sending
  a RST required a lock_sock, which can't be acquired underneath the
  vsock_table_lock.  Splitting into two phases of locking opened up new
  races, I couldn't find a solution I was really happy with. Probably
  not worth the complexity
- New prep patch passing the netns to ->has_remote_cid(), which is used
  in a later patch in the series for avoid CID collisions between nested
  H2G guests and the G2H device
- Various fixes (see individual patch change lists for more details)
- Link to v2: https://lore.kernel.org/r/20260921-vsock-guest-ns-v2-0-693bd78fde9e@meta.com

Changes in v2:
- Replace the IOCTL_VM_SOCKETS_ASSIGN_G2H_NETNS ioctl with the "vsock"
  genl family and VSOCK_CMD_DEV_NETNS_SET
- RST the peer from the reset sweep, v1 only set TCP_CLOSE locally, so
  the peer waited on a connection the guest had abandoned (Stefano)
- Drop the vsock_assign_g2h_netns helper patch, the tests use ynl cli.py
- Note why only virtio-vsock opts in (Stefano)
- Add a getter to the uAPI
- Various fixes (see individual patch change list for more details)
- Link to v1: https://lore.kernel.org/r/20260902-vsock-guest-ns-v1-0-9995383e9a8b@meta.com

---
Bobby Eshleman (7):
      vsock: constify the transport in vsock_for_each_connected_socket()
      vsock: rename the vsock pernet operations
      vsock: pass the netns to ->has_remote_cid()
      vsock: add a netlink command to assign the g2h device to a netns
      vsock/virtio: support guest device network namespace
      selftests/vsock: test the guest vsock device network namespace
      selftests/vsock: test the netns assign privilege checks

 Documentation/admin-guide/sysctl/net.rst |  50 +++
 Documentation/netlink/specs/vsock.yaml   |  97 +++++
 MAINTAINERS                              |   2 +
 drivers/vhost/vsock.c                    |  23 +-
 include/net/af_vsock.h                   |  18 +-
 include/uapi/linux/vsock_netlink.h       |  30 ++
 net/vmw_vsock/Makefile                   |   2 +-
 net/vmw_vsock/af_vsock.c                 | 497 +++++++++++++++++++++++--
 net/vmw_vsock/virtio_transport.c         |  32 +-
 net/vmw_vsock/virtio_transport_common.c  |  37 +-
 net/vmw_vsock/vsock_nl_gen.c             |  44 +++
 net/vmw_vsock/vsock_nl_gen.h             |  20 +
 tools/net/ynl/Makefile.deps              |   1 +
 tools/testing/selftests/vsock/Makefile   |   5 +
 tools/testing/selftests/vsock/config     |   1 +
 tools/testing/selftests/vsock/vmtest.sh  | 612 ++++++++++++++++++++++++++++++-
 16 files changed, 1402 insertions(+), 69 deletions(-)
---
base-commit: ac4607255f45f64654ba7dbacc26ffcdef21576f
change-id: 20260831-vsock-guest-ns-d06af451da67

Best regards,
-- 
Bobby Eshleman <bobbyeshleman@meta.com>

