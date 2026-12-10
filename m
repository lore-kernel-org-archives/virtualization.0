Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920019;
	b=0Tn0E7iY35hyOJBis94zhDkp8uNeuRerX7CUrmEk4YDAxqsQWY9auzLiGMtr/GgkK7pY
	 /vIt9rTOAt6dhYsUoil+wgsgsjAxBHgkIMIBtH4F0xDLhoW0gYe3Hnuarmn+SkMN/qnnK
	 bgMw23bLp459iTDIcpsDODclIxTNVYCojZIyhtICEjzkAmY0E8+qWtmG9hbzMAEj0h1Nz
	 JNi1qcqkQpMa7YnmjbTRvBb03w2NW5ZmWQchBr2S/ASVjWkJDC5FC0lL4RAqCOy/wkf1C
	 rjCnfNazbv3QIWvIWmR0/Sl/S61AaNIuiosIRbxQyReqEa46lKEDS8OLQbB5S+QcRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=jiUZxFnM8LEQPLktdlcrbdB/UnUcQ9skkHnwkTsfxVs=;
	b=TYu3wv1sdurmMmxPonl57hjDnlF/SW1NUf9A09Mx0FKqzf5cSztfNrDi2Un6OXEnUlsD
	 l1jTK2obNMJdDPHHZET4JX5t85xBC+AqjnbcU1hOkGW5sjPvI5X9SbFWnS3K4aTkYbuOq
	 ajxBcKP5uWjuc++/x2wW2bBiwoK+VJYQT8nmzsW3eu3Ny3HVpsMmhdbto1ibsD5jZheM2
	 8oq4dErnihn+lxL3FnVeA14Sy+scCrkXTs7nOKSXlylaLwkfE1gTsmBLmqJefA0rwUZsM
	 eiE4qFmsVHkUr67fcH07Qus7tHezarqUtw/lO1LbrHi8x4ZVShg21P4fNw4SFnlwszQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XCxZJ6+2;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA8B606A688
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 16:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA8B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XCxZJ6+2
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BA47KIo1029316;
	Thu, 10 Dec 2026 08:26:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=jiUZxFnM8LE
	QPLktdlcrbdB/UnUcQ9skkHnwkTsfxVs=; b=XCxZJ6+212RbI4aubWLPdEryevo
	l/PlIdKkp5D7MqYa/d9PR+htnTDpeNXdgOeJMB4pscx/JZX+cxH1cirmktLkeEVW
	Kv6jlLgNbAtnwQjb+fPB3WRphZDPOwyOedQDyn1ouC6ZZ2TFZCZSyrVc4RnNAfGQ
	/pfQjCfK4seb6z182BNvt9TdKzR/wSCQQz5QZDx8fQ9mH0vVWxYhv79cGG2ghenv
	KA65njs9wD7SR8CkKBJ15qNRUK8zja+7BsmLS/Lw7rU2TziA+JdSHfonqDDThz6T
	rTPUM17+i8/+JmWSNOH+u4Cugaknx0AAoG8s16MtVqUN8RuCFEooTMNI9aw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jfm25kske-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Thu, 10 Dec 2026 08:26:38 -0800 (PST)
Received: from localhost (2620:10d:c085:108::4) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Thu, 10 Dec
 2026 16:26:36 +0000
Date: Thu, 10 Dec 2026 08:26:35 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Stefano Garzarella <sgarzare@redhat.com>
CC: "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        "Jonathan
 Corbet" <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        "Stefan
 Hajnoczi" <stefanha@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        "Jason Wang" <jasowangio@gmail.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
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
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <sargun@sargun.me>, <jlinbox@meta.com>
Subject: Re: [PATCH net-next v8 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
Message-ID: <axrSu45rw7zXe2Ki@devvm29614.prn0.facebook.com>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
 <20261130-vsock-guest-ns-v8-4-5fff852d325b@meta.com>
 <axrBxx5qezmgXHSH@sgarzare-redhat>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <axrBxx5qezmgXHSH@sgarzare-redhat>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX+SPwHiJJfyCY
 Ikl7WLu62DPWhcXvf9IdG7e7k9PSjcfH2mHOYJEA+m/XQOZzLuVtaBi96gEKSn0imqj3i8y/dri
 P38aS+AfEj887kpadxyWUYLWfeRB6P9egglSL+nntuFilKAB1V6N7i6kJiRNNCotc6gzLbYDSYk
 4N73vfLjVMZsdTLGYQh6Gqoeat14Qi+GPbRvulOsRdoT3RFfYvXBDXjMnN25DwCYSDjFso8XzjW
 y5zCqAmQ6T4Y9aceE5+MBRinvr5FKgf5qRXMwGGEaLT1/iidyh8/cEUQMDizXS92nvR3MUuAThV
 tg7hd6L4X6RjLnkxOXBH0z5/tKqWeeH/WfO0o9e7T40Hj+jJCubd6W9WAbGB2RI+IPH9rFw2xG5
 AxzTuvNIftMpJIPToPJ4v7Q5fK+aewQVwHv5tSc82ieHWwyVu1zEkWU2bCFjI0ohdXV5HqnLU7S
 RI1Pb/D3apLaAA9v+WA==
X-Proofpoint-ORIG-GUID: BDJSAuP7cxn4eDBpA01fuMXbHleBbmIn
X-Authority-Analysis: v=2.4 cv=WN3qzXsR c=1 sm=1 tr=0 ts=6b1ad2be cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=VabnemYjAAAA:8 a=obkYGYCa9eBnJMKJB6kA:9 a=CjuIK1q_8ugA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: BDJSAuP7cxn4eDBpA01fuMXbHleBbmIn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXy+Ppha6jUaUQ
 vSQLSB2Hm9J7uL2On3rUmcFun1bLno4YXilrLTBtzNKhjr2GZOjmACIUZigfXVWOZBiOTDu6XjI
 rINR7T6hSPlNlkZNe9zIW38Fx0F205E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On Thu, Dec 10, 2026 at 04:21:49PM +0100, Stefano Garzarella wrote:
> On Mon, Nov 30, 2026 at 05:06:52PM -0800, Bobby Eshleman wrote:
> > Namespaces let a host isolate a VM's vsock traffic to a specific
> > namespace, but in a guest vsock traffic cannot be isolated to a
> > namespace. The vsock device is hardcoded to global mode and can't be
> > moved into a local-mode namespace.
> > 
> > Introduce a vsock generic netlink family with VSOCK_CMD_DEV_NETNS_SET,
> > which moves the device to the namespace given by the netns-fd or
> > netns-pid attribute, as rtnetlink and devlink do, or to the namespace
> > the request was sent from if neither is given.
> > 
> > VSOCK_CMD_DEV_NETNS_GET reads the assignment back, reporting the
> > namespace as an nsid relative to the caller. VSOCK_CMD_DEV_NETNS_SET
> > replies the same way for the namespace the device was moved to.
> > 
> > The command requires CAP_NET_ADMIN in the initial user namespace. A
> > privileged user wishing to "unassign" the device can move it to the
> > init_net, which is hardcoded to global mode (so no unassign call is
> > necessary).
> > 
> > Connected sockets that can no longer reach the device after a move are
> > reset with ECONNRESET, so as to prevent reachability from the previous
> > and now disallowed namespace. They are reset the same way as when the
> > device is removed (see virtio_vsock_reset_sock()), which keeps the
> > semantics simple: the old namespace sees the move as an unplug.
> > 
> > Device netns assignment is rejected when it would cause a CID collision
> > (e.g., moving a g2h device with CID 10 into a namespace with a nested
> > H2G VM with CID 10). On namespace destruction, the netdev approach
> > cannot be emulated. A netdev's IP addresses are removed before it
> > returns to init_net, which makes an address collision impossible, but
> > the vsock device keeps its CID. Instead, namespace destruction is
> > deferred until the device has moved. Again, CAP_NET_ADMIN in the init
> > user namespace is required for the assignment.
> > 
> > Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> > Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> > Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>

[...]

> > 
> > static void __exit vsock_exit(void)
> > {
> > +	genl_unregister_family(&vsock_nl_family);
> > 	misc_deregister(&vsock_device);
> > 	sock_unregister(AF_VSOCK);
> > 	proto_unregister(&vsock_proto);
> > 	unregister_pernet_subsys(&vsock_pernet_ops);
> > +
> > +	put_net_track(rcu_dereference_protected(vsock_g2h_net, true),
> > +		      &vsock_g2h_net_tracker);
> > }
> > 
> > const struct vsock_transport *vsock_core_get_transport(struct vsock_sock *vsk)
> > @@ -3247,13 +3657,18 @@ EXPORT_SYMBOL_GPL(vsock_core_register);
> > 
> > void vsock_core_unregister(const struct vsock_transport *t)
> > {
> > +	netns_tracker old_tracker;
> > +	struct net *old = NULL;
> > +
> > 	mutex_lock(&vsock_register_mutex);
> > 
> > 	if (transport_h2g == t)
> > 		transport_h2g = NULL;
> > 
> > -	if (transport_g2h == t)
> > +	if (transport_g2h == t) {
> > 		transport_g2h = NULL;
> > +		old = vsock_g2h_net_swap(&init_net, &old_tracker);
> 
> IIUC here the device goes back to init_net without the has_remote_cid()
> check that vsock_g2h_net_assign() does. If, while the device was in a local
> netns, a vhost guest in a global netns took the device's CID
> (vhost_vsock_set_cid() allows it, since the g2h CID is not visible from
> there), after reloading the virtio transport we end up with the same
> collision that assign refuses with EADDRINUSE. Is that acceptable as a
> corner case (maybe worth a comment/doc note), or should we handle it
> somehow?

This can happen and unfortunately I think we just have to accept it. The
same collision already exists if we do an unregister, start the
vhost-vsock/VM with the colliding CID, and then register again, all
without namespaces, and I'm not sure how to resolve it perfectly. Don't
love the idea of blocking registration and yielding possibly unexpected
privilege to /dev/vhost-vsock... though I guess if users already have
the power to introduce CID collision bugs its maybe not any worse to let
those users block g2h registration.

I can definitely add a comment/doc note in the resend. And maybe worth
exploring a fix for both scenarios in the future (if possible)?

> 
> > +	}
> > 
> > 	if (transport_dgram == t)
> > 		transport_dgram = NULL;
> > @@ -3262,6 +3677,10 @@ void vsock_core_unregister(const struct vsock_transport *t)
> > 		transport_local = NULL;
> > 
> > 	mutex_unlock(&vsock_register_mutex);
> > +
> > +	/* The device is gone, so release the namespace it was holding. */
> > +	if (old)
> > +		vsock_g2h_net_release(old, &old_tracker);
> > }
> > EXPORT_SYMBOL_GPL(vsock_core_unregister);
> > 
> 
> Note: the following nits were flagged by an LLM-based review, please
> double check:
> 
> - After this patch vhost_vsock_set_cid() calls __vsock_find_cid(), so
>   the only remaining user of vsock_find_cid() seems to be vsock_bind()
>   in af_vsock.c. If so, the EXPORT_SYMBOL_GPL() and the declaration in
>   include/net/af_vsock.h can be dropped and the function made static.
> - #include <linux/mutex.h> is added to include/net/af_vsock.h, but
>   nothing in the header seems to use a mutex (vsock_cid_lock()/unlock()
>   are plain function declarations). Is it still needed, or a leftover
>   from an earlier version?

Both legit, will fix.

> 
> Thanks,
> Stefano

Thanks!

-Bobby
