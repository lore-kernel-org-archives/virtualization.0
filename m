Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589424;
	b=Rzi7ppoHqMl+DGbdiEhwhoURFDC3FGTk6oqTC+j/QZIbj6zu/kPUuy/HNUlRafdmPq10
	 G6nz4XDBuWnv3narvTCQz08wczFbK+gS7JknHzuaLZgbkjmuL1WnMaJaC7dSrXK3Q1JMH
	 IoAD/upHpnPq7B9xhjeHCRIQlTATyhIunP8OySrgwUo8+MA1ybUWL07Nc/gYEl3A/74L6
	 Wk+rkVeAfn6L0vAq5/hcq+4QPmfuca40zqReRqt1TwXN3TM6vZq0eV6N9sSMukS9g0jEw
	 R6zaKt6fXBmc9w83vgzVDi1w8wDs7perWZruVujcIk+Zp+9TQz62jl9HNMxPT2kLNSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589424;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iR5NzGyZg7oZ7WoD0ToNfe9LwJfk4gKYLXnyTYbbxRU=;
	b=ILD1xpRSWFpi0oEW2yUMTscQYAHMtRS9U0sC4nLepyzNf6mmwdjEekDplbAMd8NwyKlU
	 Jtg0GCbOXX4EJGXwLuFd5y3yXehRjEu6rr2te3u2o2l8YRlaAQTk3NXptw3sSgEQSNh9j
	 VDauKzXTWPFiMOTy5UJdRL/lLTdAzmlvtcdfdcxzm52qhx6Ke2NNMK0i6hYOL7XvAmrWX
	 bbBlAqWEcSIg1pR4VNCj7h32sxe6t1JUqgoNTjrBIFNrwPqoBuLF+RFeaxip0nNA8TEe3
	 5AWwU+IOVosYhW6KfiK0EBzWLwSbmPj/UE23tna0lRQzXQ845c9KA2eBiV9l2tRmN7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=vFbIyyRV;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3979A606A32D
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 10:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3979A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=vFbIyyRV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=vFbIyyRVv1AeTrMOUyI6VslduC0Ffbw2oPW4rxZbuLNemaW53N0ZvuuQmiAeliTWpCX7zRz0jxQWe
	 FVXRbVc1OKzmaAIPsgMOMzeKt77KcZcnR9TQgAt/1EQVEK89u8hJO8JEyZoyNf6YAgoRcPEV3iouo8
	 ZzpjtViel7Jb1IhQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b2509a9001-23d31;
	Fri, 18 Dec 2026 18:23:38 +0800 (CST)
X-RM-TRANSID:2ee56b2509a9001-23d31
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b2509a1412-28c55;
	Fri, 18 Dec 2026 18:23:38 +0800 (CST)
X-RM-TRANSID:2ee26b2509a1412-28c55
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 3/3] virtio_net: keep the XDP program across suspend
Date: Fri, 18 Dec 2026 02:23:29 -0800
Message-ID: <20261218102330.5429-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179750676860.3147.16196737272102296217@kernel.org>
References: <20261214082314.15115-4-yanhaishuang@cmss.chinamobile.com> <179750676860.3147.16196737272102296217@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both Medium issues need an XDP ndo_bpf command to run while the device
is frozen, which the review itself notes is only possible with
CONFIG_SUSPEND_FREEZER=n (powerpc). On every other configuration user
space is frozen for the whole of freeze/restore, so neither window is
reachable.

> [Medium] The new 'suspended' guard in virtnet_xdp_set() tests
> vi->frozen_xdp_prog, not whether the queues exist. Are there states
> where the queues are freed but frozen_xdp_prog is NULL?

The frozen-window cases need the config above. The remaining one is a
failed restore, and that use-after-free is pre-existing: before this
patch virtnet_xdp_set() had no suspended guard at all, and a failed
restore already leaves the device unusable (virtnet_open() failed and
the queues are torn down). This patch does not add a new reachable
state here. A dedicated "queues torn down" flag that is cleared only
after a successful restore would close the pre-existing failed-restore
path too, but that is a separate hardening change, not part of the
suspend/resume regression this patch fixes.

> [Medium] virtnet_freeze() snapshots the program in one rtnl section
> and remove_vq_common() drops it in another. Could an XDP_SETUP_PROG
> arrive in between?

Only with CONFIG_SUSPEND_FREEZER=n, as above. Taking the snapshot and
remove_vq_common() under one rtnl section would be a clean improvement,
but freeze_down() between them calls virtnet_close() and other paths
that take rtnl, so it is not a trivial move. I would rather not widen a
-net fix to cover a powerpc-only window; it can follow as a separate
patch if the maintainers want it closed.

The three High items are all marked pre-existing by the review and are
not introduced here, so I would keep them out of this fix as well.

So no change for v3 unless the maintainers prefer a respin.

Thanks,
Haishuang


