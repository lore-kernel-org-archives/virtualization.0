Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563642;
	b=QlLQPF9y/5W/KKNGJpKCBZzKfzPrjjsMp7RgW9xoQGyel4US4bTm1BhRB9v0C50PJmRV
	 m/exzoI7avW/5RfADv5sRs/GyJo7g81u8AfRFl1ENo6sl+Epl3AGUZtCcd0zq/0qo0+aT
	 2uCdvGct9L/qa6mE5kJYthIcPhFHH8chVsV8gtJFLDvx5RDVZ03sUYTHoNetmnaeX1WWg
	 QKhNgWrPqMSn/bUoX31RoXnHXkHdaclAxXyv2oiDeNdRcl3XSjMVoCw4U7IooAzAgn63U
	 Z8/s2+RWIIg9otX9ld0kbUvZ2rO4XkN4GYAAOw9BC272MwC/2Xo43aeZZdp0YD+/i5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563642;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FHGHJc5n1tW0Lix0VD/riMu4uugnTtQ4s8ekLJ5ZAMQ=;
	b=Kx/MxxeAfjD690BwJSAc1IJZ7H5Iat1SIcESvmzZwE79Guf6U1Z599y7y1mRlyp0b6bh
	 cGncs3VbikoL6DE/S42DGFQdvYmOveXajFrB84Eurz1DsxYxEgvlBgOVx5L05GtNd74Re
	 kpC6czIG0zOazbl/p9BW62oDldhuuS9ZejrAvL5L117YeduZmuCOmIMWipdKJ2HUhKjcr
	 Lp+Uw0ePxhRwp0Mfr1cLSzxVPEQFdpwoU/K+esK1M8uXVY7+2ZBSCdukIRFnzQ4XeWrvA
	 9F7ngDiPy/kqNP3lF8Vm+uiQjfkbELPj7uZYH5bSBj+bUMqf86RW9Dz3302ooSTwsOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=wXxP2r7n;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2EC0606A321
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 13:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EC0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=wXxP2r7n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=wXxP2r7nWSgkIe7K7mI7habK4CuOah8NKFCQ0P8SjnVy+wZBIZnVanlRHUyIjmeq0tYNn4yZ31OzZ
	 CVhb+4QQBIb7iut0ZfIut0DV+jzEgLD/GLengjCjlG4rXQh6b4i2/25LAquozmo0HQJokd+p3++07n
	 8JUDm0pbx0D7kQ5U=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b1562a4056-ae623;
	Sun, 06 Dec 2026 21:27:10 +0800 (CST)
X-RM-TRANSID:2ee56b1562a4056-ae623
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b1562909ac-d722f;
	Sun, 06 Dec 2026 21:27:10 +0800 (CST)
X-RM-TRANSID:2ee46b1562909ac-d722f
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry cannot fix
Date: Sun,  6 Dec 2026 05:26:34 -0800
Message-ID: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

When sendmsg() or vhost_net_build_xdp() fails with an error that a retry
cannot fix, vhost_net puts the descriptor back and the worker retries the
same packet at once. The TX queue stops and the worker uses a full CPU.

Patch 1 drops the packet on -ENOMEM/-ENOBUFS from sendmsg() (e.g. an 8MB
frame on tun). Patch 2 drops packets with a bad virtio-net header in the
XDP batch path.

Trade-off of patch 1: a transient allocation failure now drops the packet
instead of retrying. With 10% of order >= 3 allocations failing in the
vhost worker, a guest TCP stream went from 104 to 42 Gbit/s; at 1% there
was no throughput loss, only some retransmits. I can add a bounded retry
instead if preferred.

Tested on x86_64 with a program that drives /dev/vhost-net and queues a
bad packet followed by a good one: before, the queue is stuck; after,
both packets complete.

The issues were found with the help of an AI coding assistant.

Haishuang Yan (2):
  vhost_net: drop TX packets that tun cannot allocate
  vhost_net: drop TX packets with a bad header in the XDP batch path

 drivers/vhost/net.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)


base-commit: ef3e21c61baa74e39a49b75318bd4541562ec43f
-- 
2.43.0



