Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142019;
	b=eIOcOOpa/9aC6CZ8I9BryPwm0FIxVeF90EchUKr7nibnWZta0SMOiIf+LdFpMZ9EpOt7
	 prxo0lcQRKB54m7xc3m5V4gB/E2Xyb3FaAWBu22lKNgr0yUaWhNW8ue/GwJftWmZVoPYC
	 pHp91KvqNuF4xCuNwxcElikdh+KZTt3IWT4A09q8XVk2g4tIT6SK8dIJrUFJw5gHoFHDL
	 9M+X07P/C3GRowpIfTGvT6AfugDymtx95WmvWoP3rFwn1PSRaCsHLidx0oHq2WoXiiuLR
	 cqLAE8Q4sL+scdi8Fj8VgdVqFLjZcj11+PIn/39dIjrGtcEQ21gImMGfbq4lLgF/KsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aI21O0qn1CjEujQ27HeScSoQkRXWSSOXQJlFVhKZBWY=;
	b=ICSp6GqqVsHDe/oBmxA7iVYFdkId2N47kCGF6Wu0IF/iSz9e0llKCLO+Rd5YLs08f/wq
	 LmiKeqV82IdRifWOcAAwMJOB2rkZ/vFOtlO3dtec+dET0z+8bz1Pn+aaMrdkqIhMsMTFg
	 av6ksT0sfpObbe2Z9+iiG1NFFr0u7Kly67EgfCRh1n/iD8lRdal+5gSOxLMEOPMvan6Yw
	 nml2Mglf0ZEUcs6HcZL50jq8+dRYvORasfmPOvcntQC7PfhhcImLQjzdfHNiREokzN1K/
	 EClm9rBLzrFU8vq+DlS0nqu5NtI+U9OxUODyETggOjEVYLmYb2uCL5CA2Q5IPeaLm4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=wjDs2XKX;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272F9606A6B7;
	Tue,  1 Dec 2026 16:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272F9606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=wjDs2XKX
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xYQaN-00DLib-El; Tue, 01 Dec 2026 17:20:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=aI21O0qn1CjEujQ27HeScSoQkRXWSSOXQJlFVhKZBWY=; b=wjDs2XKXcUit3dOCGccp1945Rr
	Qwu2L59r+PmZ9GGqAHYbjfabQ94zajQMj3Blnpxn5QtEEayZZWd2IA8OcJUIJl4YAczGO3o1S1/G4
	EPv8z6fYE6nkTodXDn1rlmWzZTq5mFAU27DX8NoGZxCOQW2dmMVB2CmsPuI3fo0bZiBa0Tbbmrpua
	qShEGfc5D+wCRAcKvOhduqBef7UGd6GIQRlMW4lt3vOpqlWe+BvG/avVGgnUfpKkWxjBQdfwQHbXy
	Ij33ZkxzDMoS7W93PQ29ZktfMdSIs3+IRfTcHb6wYjRpDdTZvWVNL8z/hKiztE6oopBSZMxvaMAp/
	GUAmVU4w==;
Received: from [10.9.9.74] (helo=submission03.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xYQa0-00069G-L5; Tue, 01 Dec 2026 17:19:44 +0100
Received: by submission03.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xYQZo-00DPam-SA;
	Tue, 01 Dec 2026 17:19:33 +0100
Message-ID: <c43c3882-00da-4f21-b80a-306abed6ca5f@rbox.co>
Date: Tue, 1 Dec 2026 17:19:31 +0100
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net-next v8 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
To: Bobby Eshleman <bobbyeshleman@meta.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin"
 <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Donald Hunter
 <donald.hunter@gmail.com>, Eric Dumazet <edumazet@kernel.org>,
 George Zhang <georgezhang@vmware.com>, Andy King <acking@vmware.com>,
 Dmitry Torokhov <dtor@vmware.com>, Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, sargun@sargun.me,
 jlinbox@meta.com, Bobby Eshleman <bobbyeshleman@gmail.com>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
 <20261130-vsock-guest-ns-v8-4-5fff852d325b@meta.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <20261130-vsock-guest-ns-v8-4-5fff852d325b@meta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 02:06, Bobby Eshleman wrote:
> +/* Reset @sk if it can no longer reach the g2h device, as an unplug of the
> + * device does (see virtio_vsock_reset_sock()).
> + */
> +static void vsock_g2h_reset_unreachable_sk(struct sock *sk)
> +{
> +	if (sk->sk_state == TCP_CLOSE || vsock_g2h_reachable_sk(vsock_sk(sk)))
> +		return;
> +
> +	sk->sk_state = TCP_CLOSE;
> +	sk->sk_err = ECONNRESET;
> +	sk_error_report(sk);
> +}

...

> +/* Move the g2h device to @net, which keeps @net alive until the device leaves
> + * again. Returns -ENODEV if no g2h transport is loaded, -EOPNOTSUPP if the
> + * loaded one cannot be moved, and -EADDRINUSE if a guest in @net already uses
> + * the device's CID.
> + */
> +static int vsock_g2h_net_assign(struct net *net, struct sk_buff *msg,
> +				struct genl_info *info)
> +{
> +	struct netlink_ext_ack *extack = info->extack;
> +	netns_tracker old_tracker;
> +	struct net *old;
> +	int ret;
> +
> +	mutex_lock(&vsock_register_mutex);
> +
> +	ret = -ENODEV;
> +	if (!transport_g2h) {
> +		NL_SET_ERR_MSG(extack, "no guest-to-host transport is loaded");
> +		goto unlock;
> +	}
> +
> +	ret = -EOPNOTSUPP;
> +	if (!vsock_net_assignable(transport_g2h)) {
> +		NL_SET_ERR_MSG(extack,
> +			       "the loaded guest-to-host transport does not support namespace assignment");
> +		goto unlock;
> +	}
> +
> +	if (transport_h2g && !transport_h2g->has_remote_cid) {
> +		NL_SET_ERR_MSG(extack,
> +			       "the loaded host-to-guest transport cannot check the device's CID");
> +		goto unlock;
> +	}
> +
> +	ret = -EADDRINUSE;
> +	if (transport_h2g &&
> +	    transport_h2g->has_remote_cid(net,
> +					  transport_g2h->get_local_cid())) {
> +		NL_SET_ERR_MSG(extack,
> +			       "a guest in the target namespace already uses the device's CID");
> +		goto unlock;
> +	}
> +
> +	ret = vsock_nl_dev_netns_fill(msg, info, net);
> +	if (ret)
> +		goto unlock;
> +
> +	ret = genlmsg_reply(msg, info);
> +	msg = NULL;
> +	if (ret)
> +		goto unlock;
> +
> +	old = vsock_g2h_net_swap(net, &old_tracker);
> +
> +	/* See vsock_maybe_set_connected() comment about synchronizing with
> +	 * connecting sockets.
> +	 */
> +	vsock_for_each_connected_socket(transport_g2h,
> +					vsock_g2h_reset_unreachable_sk);
> +

Are you sure a lockless (sk_lock-wise) reset is the right approach? I was
hoping we could "reuse" vsock_g2h_reset_unreachable() from v7 to finally
fix all those lockless transport resets. With this version, instead, we're
introducing more lockless socket state writes.

thanks,
Michal
