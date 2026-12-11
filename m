Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796983109;
	b=SX7WdbomtqOZn4++aP6Fh8C1yvz1izHpvL21bIhdjViQNVPQpEWHp+4nVyW+13FF6iA1
	 H/BbLUtIC1E243onaKk9L0QhwMWxeK6p+hiuied32mKP7CsX6rPz2wDiOrpmf7ogkUQq5
	 U7AiDM9jNiQN0RwDxTMj3xycYsVNTEO6FbrONUFkT+83bKd2ckW2bkfZhi5omShJAEZtn
	 AZPh4V7KFM8DJZJAsDh3qKEwKfWpFMiwpCWpaG6mOaURhTCva+IFwdSXh4UB9iUh920JP
	 7LdG1vbhC5+g51sli1re15UmGq46SXlJilhjI5pF4expH5UE7LKZ4/vu4A2rrYiBPUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983109;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jtn4Il2u8D5pz+eKXZRQ4n81PIUNKCjjc0JtaA77rN0=;
	b=iPjFBkOLjtRFFIQoWXleXBtO5dVGjIeIuqEYegZAi10gTqeFLvjv9x/vpL8djVmE5k5p
	 NqKEp6L6Y/IgiuGNff5CCCrG8GyqyBF4Y46O9z8UNeFn6ZozGzNwk3EdmKdNvxzRDjgoh
	 +jMtFCR7dK7HPwNhxc7spYDbeb5V5lQTIO0T54/JUiQN6N/ZkyQWBZ+9uNYMEX8INNBoe
	 hh9TylX4fgNNTBHzQSRpu5zerL5uF7R/hOK/AVwPbi9QeGQN6x/1FUkAmPBaA8HAbYgBZ
	 ppMIQXTtgVAr+30T/D6B9i91ZkN7VZlKjOvbPI2ycbyyA+ai1+qWvBK2db5TPx5Q3bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfvQQALz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15957606A32F;
	Fri, 11 Dec 2026 09:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfvQQALz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796983108;
	b=0pddazpFhIBD30CphLWym32HY3AeJnnR+gj6iWgT8mOk7muLk2AnvE5Htc6Ki3/KAoyR
	 l76uyPX8wc9jPjjxNh4n9nJt2wniQwCneOrCZulSiPnk16mLRYnq8sipBUXszfL9W+AkD
	 6TGTsli5/9Kw7yTYfFb5PJb7jKT+rhgmaM+d8beywNJhg4t6EM7I/yxB87vrD7h42uLG3
	 TbamoIFLlHYatVIhu1UCK0TwiaL5YanuNwPmYK1lTv0zsB6hIggXdGkbkpSCz0zY7vUkC
	 llurv04F6bfA/cqXLLpT9tgOvVKA/V1zlNjP0OSsWpye9yMdGv17NnQVOPop5QxC/uA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983108;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jtn4Il2u8D5pz+eKXZRQ4n81PIUNKCjjc0JtaA77rN0=;
	b=xRU/2pOaTYlFV9MgDEMd9zOHtr9bCtkhtEA2JGj4+QMNdrQ8jxzNAtchDnlT/OGToVgp
	 UkoYoCEa8mwHCTWVzrKErsNnM0lAdelKTyhvRBGTNi0Tk/cQUIbwDysefelE+iP8rlwaA
	 myuK+UWdW6MA75UwmmrX73Z335RmkIWRi9U67xQI9VfDxpIZ9NKFmw8YuWSCNX/pag5Rs
	 zS+VSTlgMbmz9tIgGKRr98eAvUN83a5kZns2mGh5QUl1xyZcKCq7YSRPQGjdp2JDoJpLL
	 PnKysOWEpdixumnEdgVMNyI1pZlaxc0DY+G7HJafYxrbWR6MUk5RhgJWk+pTAI2MSLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 496401F0092B;
	Fri, 11 Dec 2026 09:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983108;
	bh=jtn4Il2u8D5pz+eKXZRQ4n81PIUNKCjjc0JtaA77rN0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YfvQQALzBUF/6C5ZgiZA/gBueRUbU6JMBGfXakjT5wHNRqXk/YKxoDY0+9IPp3jww
	 PtJYJAAR03RyQ+Y8Prrwwum8J01B/7NXADEniEFa+bouhISKU9vEwrg/UdSgkOqsxN
	 Gh85pr9BJW7C0bzoLYh2d4d+6LF+JVsQuNu4GFkEIQLfbMGXVNJNl+Ylilxc9eF8A/
	 gZLPHrZi+fTk642ztKcn/8Fk7qsU5pfPchp8Kx7vV3GXVIxiGgLTojscljF4WKMD0+
	 fwVnW13dPzEsCDUPk9yiSV1zBq4ZDmhXHsYOFTfaO4Zw+tmSzQpezPE4/0XJ97cc4x
	 a//EzgjdT1Q6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9CA115276F;
	Fri, 11 Dec 2026 09:58:27 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 16:58:24 +0700
Subject: =?utf-8?q?=5BPATCH_net=5D_vsock/virtio=3A_account_TX_skbs_to_the?=
 =?utf-8?q?_sender=E2=80=99s_memcg?=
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
Message-Id: <20261211-vsock-l2-v1-1-762f8b038216@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgtNlA5eRRwkRg1KK62IUHp3i
 +ODz8+QJKokGJoMUR5NGnwFtg3wPvtNjC7VQJYcEqJ5UuDDnGTYOlqxR+ZOoOZXlFXffzWClxu
 mUj5MMoZ9XwAAAA==
X-Change-ID: 20261211-vsock-l2-c062f141cc3e
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 netdev@vger.kernel.org, stable@vger.kernel.org, 
 Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796983106; l=2931;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=5/vffhcO9PWjpYMlmfNqtPoZuRAVocpcFHWAGOFil6o=;
 b=bcdMCboiv0YVPAf8P/q1chyh8cfWYCc27jQBMddiIJI0512c5r4DjpKm2FDuVD8KQwstNutnd
 irMyHwiijNjC+AD0Vb9taDQ/iKByxKhwKfATCFENBj1TP1GtlhyzrBC
X-Developer-Key: i=thamrinjonathan@gmail.com; a=ed25519;
 pk=mr0q5PZVaUIrv8WvTxIfK7QVcAiRSYI8hOByBQL1ZRo=
X-Endpoint-Received: by B4 Relay for thamrinjonathan@gmail.com/20261102
 with auth_id=1383
X-Original-From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reply-To: thamrinjonathan@gmail.com
Content-Transfer-Encoding: 7bit

From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

virtio_transport_alloc_skb() allocates every packet with GFP_KERNEL, so
the memory is not accounted to any memory cgroup. A socket's receive
buffer can be raised to VIRTIO_VSOCK_MAX_BUF_SIZE (4 GiB - 1) with
SO_VM_SOCKETS_BUFFER_SIZE, which needs no privilege, and the sender can
keep sending until the buffer is full. If the receiver never reads, the
queued skbs stay in kernel memory which the sender's cgroup never sees,
so an unprivileged task can hold far more memory than its memory.max
allows.

Allocate using GFP_KERNEL_ACCOUNT instead, so the memory is accounted to
the sending task's cgroup and limited by it, as AF_UNIX and pipe buffers
already do. This fix doesn't add a cap so a task without a memcg limit
could still queue up to the buffer size per direction.

This issue was found with the help of Claude Code and confirmed with a
reproducer.

Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
This was found with the help of Claude Code while reviewing the vsock
buffer size and credit handling, and confirmed with a reproducer on
v6.12.121 (KASAN build). The code is unchanged in current net.

Testing on net (7da4f133091d) and v6.12.121 with this patch:
- the reproducer is now stopped by the memcg OOM killer at memory.max,
  and memory.current follows the queued data
- tools/testing/vsock/vsock_test over loopback: 44/44 on net (test 33
  only prints a G2H transport notice) and 26/26 on v6.12.121, where all
  26 also pass without the patch
- checkpatch.pl --strict and a W=1 build are clean

A reproducer is available. I am sending it to the vsock maintainers
privately.

Not covered: skbs allocated by the vhost worker for guest to host
traffic, which take a different path.

An alternative fix would be to cap SO_VM_SOCKETS_BUFFER_SIZE and
SO_VM_SOCKETS_BUFFER_MAX_SIZE for callers without CAP_NET_ADMIN. That
could break users who raise vsock buffers for throughput, so I went
with accounting, but I can switch if you prefer the cap.
---
 net/vmw_vsock/virtio_transport_common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df49..ab90046a038c7 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -227,7 +227,7 @@ static struct sk_buff *virtio_transport_alloc_skb(struct virtio_vsock_pkt_info *
 	if (!zcopy)
 		skb_len += payload_len;
 
-	skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);
+	skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL_ACCOUNT);
 	if (!skb)
 		return NULL;
 

---
base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
change-id: 20261211-vsock-l2-c062f141cc3e

Best regards,
-- 
Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>


