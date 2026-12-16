Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456478;
	b=h6SQqYGeHRR+OG/CzgrMPqt8MgcMkVew9hn04LfJdH4SGT1vQ+JFklCnUxC8wQ+TmB07
	 BqfnX9K7C0e8bv7wzBIMlU/AsU3NqV6z9dUhljyW+5bTR+vpWOzli6MabvDuus41Vlpq4
	 89brb7YHBZnTvddL5uEI8MOVVquT5sLKViXoXt1Q/owfJEuwbLT5GRygiIlogWPCwtyZd
	 JEsG3OBH2hmz5+HxDIIwpoeaxJ7GeqeQ/LlhxnRfUuxdIyfizYoAfDnyotWO721Xs+UXp
	 vAIIcKtbrKCft6CO/As3YeoZQJNJ7ikbhgzeB/VRDcFIgL199kb44IGNsM2CCWycwXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=tGYx3OUvTUJoqMLfheZ/Ukj48GkiID3gZU8fKAFmZN8=;
	b=vktIE+/VrrMsc1dIanP0dZ89WbSmHQc1GzECF2ZxOCiEOxTJw0OxiqHS7Trr3yyXTm7d
	 UmeN+HL8/Fn5mzRM0lQD/DqsckxsZhKUuZqho7MFNNc+xrotjR1RdckKAlVLPZpLJzHkw
	 xaBl9b1k4q6cUNeSNyu8+CC2P4AtK6x79kyQBH/1aRk9o0ZP+PH+YHGwVPZGmhsgLk9aW
	 4MdEpoT7mPwkYnIWecMW65SBDZKsaba0szP3/aJ2UihgeAVKXKB4eBJyVtK6FIeOnv9fx
	 sC1ezr2XxDrJBe4kXaO7xYZpmJlVw/hyg0wFSZ7bjAui4ORr2DiugtH/lF1e61Okv8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="XT/l1vVr";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79211606A329;
	Wed, 16 Dec 2026 21:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79211606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XT/l1vVr
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK7KmQ2352219;
	Wed, 16 Dec 2026 13:27:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=tGYx3OUvTUJ
	oqMLfheZ/Ukj48GkiID3gZU8fKAFmZN8=; b=XT/l1vVrhddOnEyBpjCk4B4nB/L
	pcWeo/Uh80XBdMlr+q7Pf9a81TBKyoda27+jg3EImzw7QPA8XqmzRbv9uZVEHsfQ
	4zvgGVKPPTSup+C06oaJk25TzOFatRHOZLI0TPls40LoOHFxPRv4r4N02R6W39Yp
	oGqThtX24E9MXwA/Hujhx5iZLbmxw/sDF9qE6uWR5lkCYC+4l4qx5v31FsQv1k+D
	dDtVVEIqf/LX9Y3PW25TRRfdoWH5Ku6OWWYmd/6Z2upfLAxicvlmDgUVA/31j/K/
	2SbRz9Qt63m9oXq9BsiLoBJ8ZixUkpVU8/laZW42rAJ1Z7zXOii6wnba9gA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk8h3kbh3-8
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 16 Dec 2026 13:27:55 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::c847) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Wed, 16 Dec
 2026 21:27:54 +0000
Date: Wed, 16 Dec 2026 13:27:54 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <virtualization@lists.linux.dev>, <kvm@vger.kernel.org>,
        "Michael S.
 Tsirkin" <mst@redhat.com>,
        Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH net-next v9 5/7] vsock/virtio: support guest device
 network namespace
Message-ID: <ayMCWv717svBWDrH@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <20261214-vsock-guest-ns-v9-5-6b4dce2b822a@meta.com>
 <sashiko-outbox-271963@kernel.org>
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
In-Reply-To: <sashiko-outbox-271963@kernel.org>
X-Proofpoint-ORIG-GUID: 18hi5toSTUiIj68KUvfvURX76mZ04Y6E
X-Proofpoint-GUID: 18hi5toSTUiIj68KUvfvURX76mZ04Y6E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NSBTYWx0ZWRfX6Zyonb6KO2Zy
 3OXv4scPseT8vRfnLPFWzKE/WBaR3IBLQzkKz2+zDBTvGFgZ/yUbHbY0y5qIb1fL3yyup6wRMWv
 7dboqjGJDFf/IP2eTIfIqg6/gwBtdz1NLorIxLJaxbhLbm6EQvPvl6G8SfD/jIQ2qqtkan5fCpk
 5jcjkqlKB3fJtNj4tVEVCoJIrb34l+1w3GPwK8TExN7xAIkkxG4Yi0Al8Dpc72ZCHJS8L8GROx2
 Gr2ZTbR615O4RJSeUQT6cnah2S0gBcVA3mTAzLgXIVrWsGJ5+xm+k7xd5W49dQ2S1nHI5FKzKA3
 XpmCVjHCHRgKTvqaqSNcnJdDOb0ea76b/jotyAQrgUe3ZqZ5QQX9Kowyh5LBeGqccxWdAhIc0Sr
 blpYJNQDq1qyApl73qJXhlof2xu85OIUXA6RuNo5I3h8gEj/2wdbLBAAwWsMdMDqup/d9+TphlB
 vUg/b9O0J1w9fO7uvVQ==
X-Authority-Analysis: v=2.4 cv=QaHzLcbv c=1 sm=1 tr=0 ts=6b23025b cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22 a=VwQbUJbxAAAA:8
 a=VabnemYjAAAA:8 a=wj4hh0zSqpuIzP7FobUA:9 a=CjuIK1q_8ugA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NSBTYWx0ZWRfX37pn9C3YDDsC
 aiTs0+JwnW1H/WKTvuMxQIbxP9x4dm/h/0HYaxcV08qG/0ho6F6w21XiT4yYAQsSQ/eNfz1SPKN
 +gnTXZalVenR2kY9dZck0S7PM8JdAWU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01

On Wed, Dec 16, 2026 at 03:24:00AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] vsock/virtio: recv_listen() ignores send_response()
>   -ENETUNREACH race
> - [Medium] vsock/virtio: swept TCP_CLOSE sockets resume sending after
>   g2h reassign
> - [Medium] vsock/virtio: virtio_transport_send_skb() taps queued TX into
>   new netns
> --
> 
> commit 7685a963d8bc235d7bcdda52dd30a2795faa2cb8
> Author: Bobby Eshleman <bobbyeshleman@meta.com>
> 
> vsock/virtio: support guest device network namespace
> 
> This commit enables network namespace assignment for the virtio-vsock
> guest-to-host device, routes RX and tap traffic using the assigned
> namespace, and gates TX and handshake completion on device reachability.
> 
> > diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
> > index 1ddb6839a8fbe..ba90815362120 100644
> > --- a/net/vmw_vsock/virtio_transport.c
> > +++ b/net/vmw_vsock/virtio_transport.c
> > @@ -150,7 +150,9 @@ static int virtio_transport_send_skb(struct sk_buff *skb, struct virtqueue *vq,
> >  	if (ret < 0)
> >  		return ret;
> >  
> > -	virtio_transport_deliver_tap_pkt(skb, NULL);
> > +	rcu_read_lock();
> > +	virtio_transport_deliver_tap_pkt(skb, vsock_g2h_net_rcu());
> > +	rcu_read_unlock();
> >  	return 0;
> >  }
> 
> [Severity: Medium]
> Can virtio_transport_send_skb() leak queued TX payloads from an isolated
> local-mode namespace into the newly assigned namespace's vsockmon taps?
> 
> When the TX virtqueue is full or tx_lock is contended, TX packets from a
> local-mode namespace net_A sit on vsock->send_pkt_queue.  Because
> vsock_g2h_net_assign() swaps vsock_g2h_net without purging queued SKBs,
> virtio_transport_send_pkt_work() drains them after the device moves to
> net_B and tags the tap with vsock_g2h_net_rcu() (net_B) instead of
> sock_net(skb->sk):
> 
> CPU0 (kworker)                    CPU1 (VSOCK_CMD_DEV_NETNS_SET)
>                                   vsock_g2h_net_assign(net_B)
>                                     vsock_g2h_net_swap(net_B)
>                                     vsock_g2h_reset_unreachable_sk()
> virtio_transport_send_pkt_work()
>   skb = dequeue(send_pkt_queue)   /* skb->sk belongs to local net_A */
>   virtio_transport_send_skb(skb)
>     virtio_transport_deliver_tap_pkt(skb, vsock_g2h_net_rcu())
>       <-- taps net_A payload into net_B's vsockmon devices
> 
> If net_B is init_net, an unprivileged user with a global-mode userns and
> vsockmon device can capture private TX data from net_A, and the stale
> packets are also still transmitted to the host after the move.  Passing
> skb->sk ? sock_net(skb->sk) : vsock_g2h_net_rcu() to
> virtio_transport_deliver_tap_pkt() avoids cross-namespace tap delivery,
> and dropping unreachable queued SKBs on reassignment stops stale TX
> transmission.

Using sock_net(skb->sk) if available sounds reasonable to avoid the tap
issue, will do in next rev. I don't think we have to worry about the
queued pkts reaching the host after a net ns reassigment though... if
the socket had access when the pkts were queued, then it is within
policy to send them. We could add SKB purging, but this is more
complexity with no real security win IMHO.

pw-bot: cr

> 
> [ ... ]
> 
> > diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> > index 027fe41c676aa..c8049dd80cbcd 100644
> > --- a/net/vmw_vsock/virtio_transport_common.c
> > +++ b/net/vmw_vsock/virtio_transport_common.c
> 
> [ ... ]
> 
> > @@ -317,6 +320,9 @@ static int virtio_transport_send_pkt_info(struct vsock_sock *vsk,
> >  	if (unlikely(!t_ops))
> >  		return -EFAULT;
> >  
> > +	if (!vsock_g2h_reachable_sk(vsk))
> > +		return -ENETUNREACH;
> > +
> >  	src_cid = t_ops->transport.get_local_cid();
> >  	src_port = vsk->local_addr.svm_port;
> >  	if (!info->remote_cid) {
> 
> [Severity: Medium]
> Can a socket reset to TCP_CLOSE by a namespace move resume sending
> control packets if the g2h device is later moved back to a reachable
> namespace?
> 
> vsock_g2h_reset_unreachable_sk() sets sk->sk_state = TCP_CLOSE while
> leaving sock->state as SS_CONNECTED.  Once the device is reassigned back
> to init_net (or another namespace reachable by vsk),
> vsock_g2h_reachable_sk() returns true again, so callers that do not check
> sk->sk_state, such as vsock_shutdown() or
> virtio_transport_notify_set_rcvlowat(), pass this guard and transmit
> VIRTIO_VSOCK_OP_SHUTDOWN or VIRTIO_VSOCK_OP_CREDIT_UPDATE to the host
> from the dead socket.

This is also true of unplug/plug. This should be a separate fix for the
shutdown/credit update paths.

> 
> [ ... ]
> 
> > @@ -1758,7 +1772,14 @@ virtio_transport_recv_listen(struct sock *sk, struct sk_buff *skb,
> >  	if (virtio_transport_space_update(child, skb))
> >  		child->sk_write_space(child);
> >  
> > -	vsock_insert_connected(vchild);
> > +	if (!vsock_maybe_set_connected(vchild)) {
> > +		release_sock(child);
> > +		/* Only reached for g2h, whose send_pkt() ignores the netns. */
> > +		virtio_transport_reset_no_sock(t, skb, sock_net(sk));
> > +		sock_put(child);
> > +		return -ENETUNREACH;
> > +	}
> > +
> >  	vsock_enqueue_accept(sk, child);
> >  	virtio_transport_send_response(vchild, skb);
> 
> [Severity: Medium]
> Should virtio_transport_recv_listen() check the return value of
> virtio_transport_send_response()?
> 
> If a g2h namespace assignment lands after vsock_maybe_set_connected()
> releases vsock_table_lock, the sweep resets child to TCP_CLOSE and the
> new reachability check in virtio_transport_send_pkt_info() makes
> virtio_transport_send_response() fail with -ENETUNREACH:
> 
> CPU0 (rx_work)                    CPU1 (VSOCK_CMD_DEV_NETNS_SET)
> virtio_transport_recv_listen()
>   vsock_maybe_set_connected(vchild)
>     /* TCP_ESTABLISHED, linked,
>        vsock_table_lock released */
>                                   vsock_g2h_net_assign()
>                                     vsock_g2h_net_swap()
>                                     vsock_g2h_reset_unreachable_sk()
>                                       child->sk_state = TCP_CLOSE
>   vsock_enqueue_accept(sk, child)
>   virtio_transport_send_response()
>     -> -ENETUNREACH (ignored)     <-- no OP_RESPONSE or OP_RST sent
> 
> Because the error is ignored, the host gets neither OP_RESPONSE nor
> OP_RST and hangs until connect_timeout expires, while accept() wakes up
> to return the dead child socket as SS_CONNECTED.  Sending
> virtio_transport_reset_no_sock() when virtio_transport_send_response()
> fails and avoiding enqueuing a reset child would prevent the peer from
> hanging.

This is expected, since it is the same behavior as if device unplug
occurred in the same window. The peer will eventually timeout. We could
modify the handling of virtio_transport_send_response()'s failure to
attempt reset_no_sock(), but I'm not sure its really worth the
complexity when peer timeout ends up in the same end state as OP_RST
would.

Best,
Bobby
