Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457444;
	b=B+2DL1GzchVhEewx5RHhqKbgQDREbeg7RLks4reFNIm4LHhIV976K2osQ2PDcuZZlCxG
	 0K16emMTpvHKr4l4jcoT4ri3IDpmYBk+J8DEY0sgSplCHcKE81gMhGMfADder7u8GtGx2
	 hk09Yq7ZyZDvLz1WZ9hWa+GKi8GRupIXmVetCuoK8e9u1uBP6aWzsOiqS1+vPNrvVi9Dp
	 y+zCWiw/V3LvRCeZ5cswfZ5khM0eavuu7/56/HtxyDQeE3ChL1TX/LcigQQeex6oB8Vrk
	 haIxKsTW/wWaAISsB5sq0XPHspYYUjUhD8f8HvGUfnogDbRXy3+i1paTPwza+bzmJxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Originating-IP:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=h3fcdb5g32/PbMIcHEvnXrMbXNxWHE6YFdjLDySKzNk=;
	b=VueCzmbggeLlivRuwBM7Ip/SJ7pPbnZU3ZB91X+WbTH/aLBFQWfpPnJ8FWLEOtqi5mmN
	 c3eAXim+9KrWWe05zY49L/VMolTWsz49Cfcoed8yfy5L1d8712taaupLn8vP7dbjXGrMB
	 JXapmU0MnfOEZNUcNiys9wVErY31WMElO7vXoQ12hJG+yOoDHbIE2ORLN3D0wqABxOjgP
	 n9g8GpSH0BIBKxYvIAYWmtphGah2E2aZT6qW8HAw2RLneHsKCe7ki+X0SdD7Y7yxyvsdL
	 XTPqgZgO855E+GxpdSI9lrdzeojcySN8pU8QonIBiNe3T8Vb7xWNFoeFS4+iVcq+8eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Lyt50SFK;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB02606A687
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 21:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB02606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Lyt50SFK
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK7Sdj1427963;
	Wed, 16 Dec 2026 13:43:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=h3fcdb5g32/PbMIcHEvnXrMbXNxWHE6YFdjLD
	ySKzNk=; b=Lyt50SFKJTlsXMuZkSr5eidcK5V7nloKjiVxYNrpNpRm6BnnJGi//
	ro6+TygNm4tLVXwYFS3Ht7UcJXYTZgyEYj+dmel69CFENUk0QFKzy5im5UIccdBY
	93aEp4nWwMMiik5UxFeLtMLJ/LZNizncw+sp0lV/Iy474k/xghkRH9bTVRCIA0Gm
	I64ls0lkQEDultMJMKTGuyqRoQJJw2vulW1O26ysPS+9FIKKE++9B/m07j63cQkf
	PuAZnMdiuRHQRCCmtaWxNxKruLCPMDEtANx6SJ/zKERd8qZXjdzW/1IIJnn8zLO9
	tesPwdoTIyM/FujRPmiBP5JNs2Li9e9PA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jka9ftdbq-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 16 Dec 2026 13:43:40 -0800 (PST)
Received: from localhost (2620:10d:c0a9:76::dac1) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Wed, 16 Dec
 2026 21:43:39 +0000
Date: Wed, 16 Dec 2026 13:43:39 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <sgarzare@redhat.com>, <davem@davemloft.net>, <kuba@kernel.org>,
        <pabeni@redhat.com>, <horms@kernel.org>, <corbet@lwn.net>,
        <skhan@linuxfoundation.org>, <stefanha@redhat.com>, <mst@redhat.com>,
        <jasowangio@gmail.com>, <xuanzhuo@linux.alibaba.com>,
        <eperezma@redhat.com>, <shuah@kernel.org>, <rdunlap@infradead.org>,
        <donald.hunter@gmail.com>, <edumazet@kernel.org>,
        <georgezhang@vmware.com>, <acking@vmware.com>, <dtor@vmware.com>,
        <willemb@google.com>, <virtualization@lists.linux.dev>,
        <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <linux-doc@vger.kernel.org>, <kvm@vger.kernel.org>,
        <linux-kselftest@vger.kernel.org>, <sargun@sargun.me>,
        <jlinbox@meta.com>
Subject: Re: [PATCH net-next v9 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
Message-ID: <ayMGCzWaZ35ZHiA3@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-4-6b4dce2b822a@meta.com>
 <179745620302.3136.16837259850928421689@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179745620302.3136.16837259850928421689@kernel.org>
X-Proofpoint-ORIG-GUID: Bc0EPURvjBe4lGaSWslcRtEMfr-cmuEt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX7+hHT6n+qSxC
 Vw/U2boSbRSiY3y3IA2AD7K2/mgPeq71hfwOZRZTRpAKYaq6Ew9eih4iElDgP8CHyreG0+ISvO+
 sAvv4t906cbtd1JUE0WeLrancy58q38=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX03hkmZgcoijO
 RVCD57peNcZyCJN3BiLY7AfJuuVsb/ka6+uFbu/XOevSa162oAgaWezYxq6JG7tJIwhvbxz4wIY
 gbQ5L5tdrHcIk4B7cRXRbmMZ5TRzLSbWe9CjuKFweWRXm5a34UH4OOHBDD9K09DX1h91MgflNMD
 MpJuOTvBAHdj6qfozFoE2dXHsDoAma0480kzDZ6ZbwWDkN4lYZhntWPIvvShGgh6kk/hPz26maM
 2ibDC9TyahqkaxHpQDNta9kvLb+7ElnJAKREagaFm3OX4gGtrQ8ptUWvJJXnXDEme1jioZPJL/q
 3DqxxrX2jKqXMYs+lkZ8pDFf7L2FR2A5xOSCV6Naj3aJBFjP1KWlw/8ftGMkEVSTxz/DCUxHvp8
 qhVtrw8bWK9yztXGNj939n1m199jrJga1SzFp0g+/+9aioNIhx9jEHOckRdLn2Pkc0TKEcJ+QN4
 IJtJoIi0v6lNs7RDhFA==
X-Authority-Analysis: v=2.4 cv=XvNvqlF9 c=1 sm=1 tr=0 ts=6b23060c cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22 a=9R54UkLUAAAA:8
 a=VabnemYjAAAA:8 a=VwQbUJbxAAAA:8 a=ubk0NpIsidG_aNJGrIwA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=YTcpBFlVQWkNscrzJ_Dz:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: Bc0EPURvjBe4lGaSWslcRtEMfr-cmuEt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01

On Wed, Dec 16, 2026 at 09:23:23PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 � High: 0 � Medium: 1 � Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] vsock: vsock_g2h_reset_unreachable_sk() TCP_CLOSE races with
>   vsock_connect()
> 
> --
> 
> > diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> > --- a/net/vmw_vsock/af_vsock.c
> > +++ b/net/vmw_vsock/af_vsock.c
> > @@ -742,7 +837,240 @@ bool vsock_find_cid(unsigned int cid)
> >  
> >  	return false;
> >  }
> > -EXPORT_SYMBOL_GPL(vsock_find_cid);
> > +EXPORT_SYMBOL_GPL(__vsock_find_cid);
> > +
> > +static bool vsock_find_cid(struct net *net, unsigned int cid)
> > +{
> > +	bool found;
> > +
> > +	mutex_lock(&vsock_register_mutex);
> > +	found = __vsock_find_cid(net, cid);
> > +	mutex_unlock(&vsock_register_mutex);
> > +
> > +	return found;
> > +}
> > +
> > +/* Return the namespace the g2h device is assigned to, with a reference held.
> > + *
> > + * The assignment itself holds a reference, so the namespace cannot be going
> > + * away here and this never fails.
> > + */
> > +struct net *vsock_g2h_net_get(netns_tracker *tracker)
> > +{
> > +	struct net *net;
> > +
> > +	rcu_read_lock();
> > +	net = rcu_dereference(vsock_g2h_net);
> > +	get_net_track(net, tracker, GFP_ATOMIC);
> > +	rcu_read_unlock();
> > +
> > +	return net;
> > +}
> > +EXPORT_SYMBOL_GPL(vsock_g2h_net_get);
> > +
> > +/* True if @net is still the namespace the device is assigned to. Cheap enough
> > + * to call per packet on the RX path.
> > + */
> > +bool vsock_g2h_net_eq(const struct net *net)
> > +{
> > +	return rcu_access_pointer(vsock_g2h_net) == net;
> > +}
> > +EXPORT_SYMBOL_GPL(vsock_g2h_net_eq);
> > +
> > +bool vsock_g2h_net_reachable(struct net *net)
> > +{
> > +	bool reachable;
> > +
> > +	rcu_read_lock();
> > +	reachable = vsock_net_check_mode(net, rcu_dereference(vsock_g2h_net));
> > +	rcu_read_unlock();
> > +
> > +	return reachable;
> > +}
> > +EXPORT_SYMBOL_GPL(vsock_g2h_net_reachable);
> > +
> > +static bool vsock_g2h_reachable_sk(struct vsock_sock *vsk)
> > +{
> > +	if (!vsock_net_assignable(vsk->transport))
> > +		return true;
> > +
> > +	return vsock_g2h_net_reachable(sock_net(sk_vsock(vsk)));
> > +}
> > +
> > +/* Move @vsk to TCP_ESTABLISHED and into the connected table, unless the device
> > + * has moved to a namespace @vsk cannot reach. Returns false without doing
> > + * either in that case.
> > + *
> > + * The reset sweep walks the same table under the same lock, so an assign
> > + * cannot land between the check and the insert: either the sweep finds @vsk
> > + * and resets it, or @vsk is never added.
> > + */
> > +bool vsock_maybe_set_connected(struct vsock_sock *vsk)
> > +{
> > +	struct list_head *list;
> > +	bool reachable;
> > +
> > +	list = vsock_connected_sockets(&vsk->remote_addr, &vsk->local_addr);
> > +
> > +	spin_lock_bh(&vsock_table_lock);
> > +	reachable = vsock_g2h_reachable_sk(vsk);
> > +	if (reachable) {
> > +		sk_vsock(vsk)->sk_state = TCP_ESTABLISHED;
> > +		__vsock_insert_connected(list, vsk);
> > +	}
> > +	spin_unlock_bh(&vsock_table_lock);
> > +
> > +	return reachable;
> > +}
> > +EXPORT_SYMBOL_GPL(vsock_maybe_set_connected);
> > +
> > +/* Reset @sk if it can no longer reach the g2h device, as an unplug of the
> > + * device does (see virtio_vsock_reset_sock()).
> > + */
> > +static void vsock_g2h_reset_unreachable_sk(struct sock *sk)
> > +{
> > +	if (sk->sk_state == TCP_CLOSE || vsock_g2h_reachable_sk(vsock_sk(sk)))
> > +		return;
> > +
> > +	sk->sk_state = TCP_CLOSE;
> > +	sk->sk_err = ECONNRESET;
> > +	sk_error_report(sk);
> > +}
> > +
> > +/* Point the g2h device at @net, taking the reference that keeps @net alive,
> > + * and return the namespace it leaves behind.
> > + */
> > +static struct net *vsock_g2h_net_swap(struct net *net, netns_tracker *old)
> > +{
> > +	lockdep_assert_held(&vsock_register_mutex);
> > +
> > +	*old = vsock_g2h_net_tracker;
> > +	get_net_track(net, &vsock_g2h_net_tracker, GFP_KERNEL);
> > +
> > +	return rcu_replace_pointer(vsock_g2h_net, net,
> > +				   lockdep_is_held(&vsock_register_mutex));
> > +}
> > +
> > +/* Drop the namespace the device just left, once the readers that may still
> > + * see it in vsock_g2h_net_get() are gone. Runs without the mutex held.
> > + */
> > +static void vsock_g2h_net_release(struct net *old, netns_tracker *tracker)
> > +{
> > +	synchronize_rcu();
> > +	put_net_track(old, tracker);
> > +}
> > +
> > +/* Report @g2h as an nsid relative to the caller. With @hide_unreachable, a
> > + * caller that cannot reach @g2h is told NETNSA_NSID_NOT_ASSIGNED instead.
> > + */
> > +static int vsock_nl_dev_netns_fill(struct sk_buff *msg, struct genl_info *info,
> > +				   struct net *g2h, bool hide_unreachable)
> > +{
> > +	struct net *net = genl_info_net(info);
> > +	bool equal;
> > +	void *hdr;
> > +	s32 id;
> > +
> > +	lockdep_assert_held(&vsock_register_mutex);
> > +
> > +	equal = net_eq(net, g2h);
> > +	if (!equal) {
> > +		if (hide_unreachable && vsock_net_assignable(transport_g2h) &&
> > +		    !vsock_net_check_mode(net, g2h))
> > +			id = NETNSA_NSID_NOT_ASSIGNED;
> > +		else
> > +			id = peernet2id_alloc(net, g2h, GFP_KERNEL);
> > +	}
> > +
> > +	hdr = genlmsg_iput(msg, info);
> > +	if (!hdr)
> > +		return -EMSGSIZE;
> > +
> > +	if (!equal && nla_put_s32(msg, VSOCK_A_NETNS_ID, id)) {
> > +		genlmsg_cancel(msg, hdr);
> > +		return -EMSGSIZE;
> > +	}
> > +
> > +	genlmsg_end(msg, hdr);
> > +
> > +	return 0;
> > +}
> > +
> > +/* Move the g2h device to @net, which keeps @net alive until the device leaves
> > + * again. Returns -ENODEV if no g2h transport is loaded, -EOPNOTSUPP if the
> > + * loaded one cannot be moved, and -EADDRINUSE if a guest in @net already uses
> > + * the device's CID.
> > + */
> > +static int vsock_g2h_net_assign(struct net *net, struct sk_buff *msg,
> > +				struct genl_info *info)
> > +{
> > +	struct netlink_ext_ack *extack = info->extack;
> > +	netns_tracker old_tracker;
> > +	struct net *old;
> > +	int ret;
> > +
> > +	mutex_lock(&vsock_register_mutex);
> > +
> > +	ret = -ENODEV;
> > +	if (!transport_g2h) {
> > +		NL_SET_ERR_MSG(extack, "no guest-to-host transport is loaded");
> > +		goto unlock;
> > +	}
> > +
> > +	ret = -EOPNOTSUPP;
> > +	if (!vsock_net_assignable(transport_g2h)) {
> > +		NL_SET_ERR_MSG(extack,
> > +			       "the loaded guest-to-host transport does not support namespace assignment");
> > +		goto unlock;
> > +	}
> > +
> > +	if (transport_h2g && !transport_h2g->has_remote_cid) {
> > +		NL_SET_ERR_MSG(extack,
> > +			       "the loaded host-to-guest transport cannot check the device's CID");
> > +		goto unlock;
> > +	}
> > +
> > +	ret = -EADDRINUSE;
> > +	if (transport_h2g &&
> > +	    transport_h2g->has_remote_cid(net,
> > +					  transport_g2h->get_local_cid())) {
> > +		NL_SET_ERR_MSG(extack,
> > +			       "a guest in the target namespace already uses the device's CID");
> > +		goto unlock;
> > +	}
> > +
> > +	/* The caller picked @net, so tell it where the device went even if it
> > +	 * cannot reach it there.
> > +	 */
> > +	ret = vsock_nl_dev_netns_fill(msg, info, net, false);
> > +	if (ret)
> > +		goto unlock;
> > +
> > +	ret = genlmsg_reply(msg, info);
> > +	msg = NULL;
> > +	if (ret)
> > +		goto unlock;
> > +
> > +	old = vsock_g2h_net_swap(net, &old_tracker);
> > +
> > +	/* See vsock_maybe_set_connected() comment about synchronizing with
> > +	 * connecting sockets.
> > +	 */
> > +	vsock_for_each_connected_socket(transport_g2h,
> > +					vsock_g2h_reset_unreachable_sk);
> > +
> > +	mutex_unlock(&vsock_register_mutex);
> > +
> > +	vsock_g2h_net_release(old, &old_tracker);
> > +
> > +	return 0;
> > +
> > +unlock:
> > +	mutex_unlock(&vsock_register_mutex);
> > +	nlmsg_free(msg);
> > +
> > +	return ret;
> > +}
> >  
> >  static struct sock *vsock_dequeue_accept(struct sock *listener)
> >  {
> 
> [Severity: Medium]
> Can this race with a connect() that is just completing?
> 
> virtio_transport_recv_connecting() calls vsock_maybe_set_connected(),
> which moves the socket to TCP_ESTABLISHED and links it into
> vsock_connected_table. It then sets sock->state to SS_CONNECTED and
> wakes the sleeper in vsock_connect(). Suppose an assign runs before
> vsock_connect() looks at sk_state again. Then
> vsock_g2h_reset_unreachable_sk() overwrites sk_state with TCP_CLOSE and
> sets sk_err. It does this without lock_sock(), so it can also land
> after vsock_connect() has retaken the lock.
> 
> vsock_connect() then fails its TCP_ESTABLISHED/TCP_CLOSING check. It
> leaves through sock_error() (or the signal/timeout branch) and sets
> sock->state back to SS_UNCONNECTED. The socket is still linked in
> vsock_connected_table and still has vsk->transport set, so userspace can
> connect() it again:
> 
> - with the same G2H transport, vsock_assign_transport() returns early
>   without calling ->release(). remote_addr is rewritten while the
>   socket is hashed, and __vsock_insert_connected() does a second
>   list_add() of vsk->connected_table. That corrupts the table and leaks
>   the sock_hold() reference.
> 
> - with a different transport, ->release() and ->destruct() free
>   vsk->trans while TX skbs queued after the connection was established
>   are still in flight. virtio_transport_consume_skb_sent() then
>   dereferences the freed or NULL vsk->trans.
> 
> The signal/timeout branch also calls vsock_transport_cancel_pkt(). That
> may now purge OP_RW data rather than the OP_REQUEST it expects. The
> SS_UNCONNECTED state also lets listen() run on a socket that is still in
> the connected table.
> 
> This needs CAP_NET_ADMIN in init_user_ns and a narrow window, but the
> end result is list corruption or a use-after-free. The changelog says
> vsock_connect_close() was split into its own patch to stop exactly this
> sock->state reset, but I can't find it in this series or the base tree.
> Is it meant to be a prerequisite? If not, should vsock_connect() treat a
> socket that already reached SS_CONNECTED as established, instead of
> handling the ECONNRESET as a failed connect?
> 
> -- 
> Sashiko AI review � https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-vsock-guest-ns-v9-0-6b4dce2b822a%40meta.com

Yes, a2966c7be52f ("vsock: only undo SS_CONNECTING when connect()
fails") in net and net-next.

Best,
Bobby
