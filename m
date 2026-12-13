Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170847;
	b=mLmqlagNzedyAprwwynOC4/RzDS9NB4DtlgF4FCoyjPAqOLl43fvNU3FLx8R8xs69MA4
	 Buit1BQ2KBTt9qehLw+yovin8VHV3dpkaYDQ537Xv1nlBdZ6459YKWEciaEZm7ATktKTe
	 i2l4D7+RTfVfw/WuZVqnjjiyLZFb5rCV0ZKjrwEb7DFazK0Wgi//2fcQ5JUaklQeXcElt
	 rC2YpcxpNJTQv/MBmSgGN1assbhTcKYHiDQkcuGjDrVYsKvnS3H38OmMYnIT506h1Vn3Q
	 MSmgS1KaQjL9ttiMLLRvenvWXZNS7FPXuGu0NKfp3ulfaJuNM5WGc+bgRI/IFcTM+JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Klz4yQcWex3TnfXwyqYlcoBAVaBycGX7OeXKfqHEy8=;
	b=TfM+0F1awyBwYbQZt1ObFx8Isjsfja573S+nIq6HtihHNYNtEKbP/XaHUnOC1qQYRwFo
	 kL6XWvjWqVpg/G3rVOwn1/vG0wujkZV55iqwihzVfFn7OU7QDw+Cp/Tha77p55/uyJknG
	 4m/0oahwUvleM63yx811yuQ395kfJF8IkHQpBqTBZPVtVwnbxi56Fw/4W9HLzV5iTYe2w
	 kSNroqByQg8WpeH4uhDMZ04svm4U4ILl0DdK14LFmKrlo0HOkjH3eJMWXAw5t0NZogdf0
	 4ivfg/CXI2iItTUe1Arv+A+/Ti1X5gT3lxr7IkOOoSs9ydNtOu6i00HYyI264LaQ4ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhNdQqYC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A07D606A327;
	Sun, 13 Dec 2026 14:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhNdQqYC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC141F01562;
	Sun, 13 Dec 2026 14:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170846;
	bh=6Klz4yQcWex3TnfXwyqYlcoBAVaBycGX7OeXKfqHEy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YhNdQqYCGfoi83Zo2m/n8OV7lJ7NNWty+VkCQCmgFY04a3+pHZjpwoIHEIwf+iGJ1
	 oLtgQJ57+0CR5vHzTqKcnXhE/mZPuqis9LmUxirZW0a8zNbRPARJfMcArfeNiJnp+B
	 /6ivB3QUCAFmKEDR6nKBFCNW2sX7yTV/8MPgfRctj8xAM8EktkkhyM5LKaEQYqM1Me
	 C3rptHczVOCWstopE+yW6Ef6H7slFh/mV/V4mgH/HJkFPmg7kkzvkPNvbz0WlOomky
	 /p0OiXLXLOdTu1PfdZkNXOK+NscP8x7/Qii0LeLuAyeWZ1xokjyuroSCvQH9j7E+XM
	 4a7VjT6bgcMlg==
Message-ID: <sashiko-outbox-266847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/3] virtio_net: restore the VLAN filter table on
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, bpf@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212140643.47640-3-yanhaishuang@cmss.chinamobile.com>
References: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
 <20261212140643.47640-3-yanhaishuang@cmss.chinamobile.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 14:07:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_net: vlan_get_rx_ctag_filter_info() skips restore
  without 8021q.ko
--

commit 6165e4cc981f4107bdb33b35e6ce44a584d2b501
Author: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

virtio_net: restore the VLAN filter table on resume

This commit keeps RTNL held across netif_device_attach() in
virtnet_restore_up() and calls vlan_get_rx_ctag_filter_info() to restore
802.1Q VLAN filters after resume.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index cb336f9cc5b39..fea8ce256eed0 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -5826,16 +5826,23 @@ static int virtnet_restore_up(struct virtio_devic=
e *vdev)
[ ... ]
> +	/* Needs netif_device_present(), so do it after attaching */
> +	if (vlan_get_rx_ctag_filter_info(vi->dev))
> +		netdev_warn(vi->dev, "Failed to restore VLAN filters\n");
> +	rtnl_unlock();

[Severity: Medium]
Can vlan_get_rx_ctag_filter_info() silently skip restoring the VLAN filters
when CONFIG_VLAN_8021Q=3Dm and 8021q.ko is not loaded?

With CONFIG_VLAN_8021Q=3Dm, vlan_core.o is built into vmlinux while
net/8021q/vlan.c lives in 8021q.ko.  A VLAN-filtering bridge port calls
built-in vlan_vid_add() via __vlan_vid_add() to populate dev->vlan_info
and program virtnet_vlan_rx_add_vid() without loading 8021q.ko.

Because vlan_device_event() in net/8021q/vlan.c is the only listener for
NETDEV_CVLAN_FILTER_PUSH_INFO, vlan_get_rx_ctag_filter_info() returns 0
without warning when 8021q.ko is absent.  The reset device is then left
with an empty VLAN filter table and drops tagged packets after resume.

Tracking active 802.1Q VIDs in virtio_net or calling a built-in vlan_core.c
helper directly on dev->vlan_info would avoid depending on 8021q.ko.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212140643.4764=
0-1-yanhaishuang@cmss.chinamobile.com?part=3D2
