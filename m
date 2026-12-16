Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458805;
	b=m6/jcLw44kMkSXq8QVlWO3In3MK1Weq0AWFZ+0TXM9z0siWxLtGBX5OTP6ucJGyRZUAy
	 Lgp9CP9iwN9mfBcAySfedv8b7ddtUpeY+SfcGYHzdHpyF95/rbKBt96m7iGRYsZrkregI
	 DAcurRrVhGhOK/NNuaaS2/v+MT966okJn3XXg2Z2ix8c+lCFOieWcm9s0po7ZH4unjKs1
	 8ZSVYXykAOUlkQXuDqM4iMulyJVSSlsR3slRetW/43QS1AJOokcptJsXtG1g1neR4Yn/O
	 FJd4eHJgmk74Xa/fSJcmJ4GNWkWZZhfjXQcvLvZvVkSz+iDAJq9LOQr9Q19XC49xW7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Originating-IP:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=0E//p7gRkV76q7VU2IYf8+Ot5yob4Xm9f+QNIjyisrU=;
	b=vhlnDk3fE9DlQs/YMA5huh8FGuLYFTLxhRDEsgpVZejYQylIxN5jjB2IdZ84Ht73Ugn5
	 jI5broUTAYicRimTZnAtGCcQ3yTjKxyIPOv2TU7ShlJg+Wd1JbCM6Y+JIg8HCFmACk2aL
	 /TxV6vyIpra6SfbS4qmP/L3u/uh16W1N5n7oUTFb6DSf6p80XOukuVxsjNWuoDbMykM64
	 bvpoWSwN6M04w48N44ObBrcDAgi2nno7/r3fafOp8qAHnZwyN7hVjrg6oJ+hXlK2IJR2V
	 JVISm/2t41m171H8oio7xRU+UShD7VdxD2Im+kWOgi1U7KjeyPzfPTOKa4wumkRMGhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HDk9Gw1t;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66E8606A326
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 22:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A66E8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HDk9Gw1t
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK7Ovo2774666;
	Wed, 16 Dec 2026 14:06:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=0E//p7gRkV76q7VU2IYf8+Ot5yob4Xm9f+QNI
	jyisrU=; b=HDk9Gw1t3/0eVcdGGe/MAq+AtMIu+LH9kqquqfFSwd0LI89qciYPP
	74qAvFX7tYSJWzYSfybNykeUk8rpjeetKdDoPjS7UwnB9sQjvIbOIpkuiMhMcbJ0
	Ha9c7WwzB7FfNcj8obZqK98LwtEMSon1pZSm1K2eTlO1QQHGoVkQ12W+NVQW1ynS
	niO97Y6oWvY4c7GKbxlbqWb33WmaO+lJaxi4vUW/e7WP7KrHl0WuUrjc6NuCseDH
	U2PfIAYYWJaYGz65wPQrmgBwdooo8xeW2xXfG1EuQdpjR1JYHQFcQz4uNL2dowLO
	J5il2zIIxDlBWmYop7le3P4I5nG5EkpFA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkyaut1yy-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 16 Dec 2026 14:06:31 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::2ddd) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Wed, 16 Dec
 2026 22:06:30 +0000
Date: Wed, 16 Dec 2026 14:06:30 -0800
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
Subject: Re: [PATCH net-next v9 5/7] vsock/virtio: support guest device
 network namespace
Message-ID: <ayMLZp06roPqcuc/@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-5-6b4dce2b822a@meta.com>
 <179745620512.3136.4399623573633333377@kernel.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179745620512.3136.4399623573633333377@kernel.org>
X-Proofpoint-ORIG-GUID: Lw6wH-GMLlctW9OmDtoFUEELyJLqyjGG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfXze8PQu7k8Ndn
 AYGvuF1VqGH+4lY8AZKEPk/zRnxyYMmlqqqOFdx1chSUPD6SXd7cauq0rkt6VtXES7nkhANCk7X
 /5CbDGzmWFL462dBiGOHA2ED4tJezucRDInZscL6GOeF80Kqp4aBteCBit6ulbt7C3+DbCZLSPJ
 ZDs0QjZiQ3PCqmHVn4H8lVDr/I6ROmL3tqh8nAaIN7Q7j4wOt7GD5UedGIKv1LRwFIbiuzkAz3e
 1CR5uDpgSFgP++mgphSGWDa4/hO7Rov+XFnxyDQ2OFzzpETPEtgQbaKJxhbKp5O9+bll/6vBPVY
 4wl03dMgLdOov1Bq1IL93Ybhq4qRXxXFQoSLakrx4B5KmSn4YBAWgMyoFg5nnGd5HMETl3/7o/H
 NGi1VYXZ21ejh8Ox1nnJnjEhETIQjmL/Fyx9YM6IoEj0XO/aro/5ASDkO6xREL4XcsbSDVg694B
 Ig6JZDJ9o6qfOzxwm4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NyBTYWx0ZWRfX+jZMCWsEPEA3
 ax1nyIanJPbqGK57X3rSqhwxVEqvdhwy8E3nzqSqkGmGmHzNjuMoArxVNLXdLsZFA5cnXaxsXbs
 dxOOjJ4Xd8A060Syh4OeA8hPDNT/bvY=
X-Proofpoint-GUID: Lw6wH-GMLlctW9OmDtoFUEELyJLqyjGG
X-Authority-Analysis: v=2.4 cv=APblVvzv c=1 sm=1 tr=0 ts=6b230b67 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22 a=VwQbUJbxAAAA:8
 a=kvHJT23rO91X4ZnSK0kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01

On Wed, Dec 16, 2026 at 09:23:25PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 3 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] After this patch, VSOCK_CMD_DEV_NETNS_SET can move the virtio-
>   vsock device into a local-mode netns.
> - [Medium] The commit message says sockets cut off by an assign are
>   stopped from sending because virtio_transport_send_pkt_info() returns…
> - [Medium] virtio_transport_send_skb()
>   (net/vmw_vsock/virtio_transport.c:153-155) now picks the vsockmon tap…
> 
> --
> 
> vsock/virtio: support guest device network namespace
> 
> This makes the virtio-vsock device assignable to a network namespace by
> setting .netns_assign_allow, and lets stream and seqpacket sockets from
> any netns that can reach the device use it. The rx path re-reads the
> assigned netns per packet, and the handshake paths now go through
> vsock_maybe_set_connected(). virtio_transport_send_pkt_info() refuses to
> send from a netns that can no longer reach the device.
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
> 
> This takes the tap netns for a TX packet from the netns the device is
> assigned to when the skb is added to the vq. It does not use the netns
> that produced the skb. Can this deliver one namespace's packets to
> another namespace's vsockmon taps?
> 
> virtio_transport_send_pkt() ignores its net argument and may defer the
> skb to vsock->send_pkt_queue. Suppose a socket in netns A queues skbs
> there, for example because the TX vq is full or tx_lock is contended.
> VSOCK_CMD_DEV_NETNS_SET then moves the device to local-mode netns B, and
> vsock_g2h_net_assign() does not purge the queue. Later:
> 
> virtio_transport_send_pkt_work()
>   virtio_transport_send_skb()
>     virtio_transport_deliver_tap_pkt(skb, B)
>       __vsock_deliver_tap()
>         if (!vsock_net_check_mode(dev_net(tmp->dev), net))
>             continue;
> 
> B is in local mode, so this matches only B's own vsockmon devices. B's
> taps then get clones of A's packets, payload included. Before this
> patch the TX tap call passed NULL, so a local-mode netns never saw this
> traffic.
> 
> Anyone with CAP_NET_ADMIN over B, such as container root in its own user
> ns, could create a vsockmon device in B ahead of time.
> 
> Could the tap netns come from sock_net(skb->sk) when skb->sk is set? Or
> could the in-flight packets of the reset sockets be purged or filtered
> on assign?

Yes, will do the fallback (mentioned in other thread).

pw-bot: cr

> 
> [ ... ]
> 
> > @@ -587,6 +589,7 @@ static struct virtio_transport virtio_transport = {
> >  		.seqpacket_has_data       = virtio_transport_seqpacket_has_data,
> >  
> >  		.msgzerocopy_allow        = virtio_transport_msgzerocopy_allow,
> > +		.netns_assign_allow       = true,
> 
> [Severity: Medium]
> 
> With this set, VSOCK_CMD_DEV_NETNS_SET can move the device into a
> local-mode netns. vsock_g2h_net_assign() then sweeps the connected
> sockets with vsock_g2h_reset_unreachable_sk(). Is the host peer of those
> connections ever told they were reset?
> 
> The sweep changes only local state:
> 
> net/vmw_vsock/af_vsock.c:vsock_g2h_reset_unreachable_sk() {
>     ...
> 	sk->sk_state = TCP_CLOSE;
> 	sk->sk_err = ECONNRESET;
> 	sk_error_report(sk);
> }
> 
> When the guest application later closes the socket,
> virtio_transport_release()->virtio_transport_close() returns early for
> TCP_CLOSE:
> 
> 	if (!(sk->sk_state == TCP_ESTABLISHED ||
> 	      sk->sk_state == TCP_CLOSING))
> 		return true;
> 
> So neither a SHUTDOWN nor a RST goes out. The new check in
> virtio_transport_send_pkt_info() also returns -ENETUNREACH for anything
> else the socket tries to send, including virtio_transport_reset().
> 
> The host side stays ESTABLISHED. It only finds out if it sends on that
> tuple, because then virtio_transport_reset_no_sock() replies with a RST.
> A host application that only reads, such as a server blocked in recv()
> or poll() waiting for the guest's next request, would wait forever and
> keep the connection open.
> 
> The v3 changelog says the sweep RST was dropped on purpose. Still, the
> device keeps working after the move, unlike a real unplug. This patch
> also sends a RST to the host when it aborts a handshake in
> virtio_transport_recv_listen() and virtio_transport_recv_connecting().
> 
> Should the sweep also tell the host about the established connections it
> drops?

No. Discussed ad nauseam in previous versions.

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
> 
> [Severity: Medium]
> 
> The commit message says this check stops sockets reset by an assign
> from sending. Is one lockless check before the send loop enough to keep
> data from the old netns off the device?
> 
> The check runs once, before the per-skb loop that calls
> t_ops->send_pkt(). Take a sender in global netns A that holds
> lock_sock:
> 
> CPU1 (sender in A)               CPU2 (assign to local netns B)
> virtio_transport_send_pkt_info()
>   vsock_g2h_reachable_sk() true
>                                  vsock_g2h_net_assign()
>                                    vsock_g2h_net_swap()
>                                    vsock_for_each_connected_socket(
>                                      vsock_g2h_reset_unreachable_sk)
>   do {
>     virtio_transport_alloc_skb()
>     t_ops->send_pkt()
>   } while (rest_len);
> 
> The sweep does not take lock_sock, and nothing waits for a grace period
> between the swap and the sweep. The remaining iterations keep sending.
> virtio_transport_send_pkt() checks only the_virtio_vsock and the
> destination CID before it queues the skb.
> 
> There is a second case. skbs from A that are already on
> vsock->send_pkt_queue at assign time (for example, TX vq full) are
> drained later by virtio_transport_send_pkt_work(), with no reachability
> filter. The assign path does not call virtio_transport_purge_skbs() or
> cancel_pkt for the sockets it resets.
> 
> The sweep sends no RST, so the host still treats these connections as
> live and accepts the data. Data from A keeps reaching a device that
> local-mode netns B now owns.
> 
> The unplug path is stricter. virtio_vsock_remove() clears
> the_virtio_vsock and calls synchronize_rcu() before teardown, and
> send_pkt() checks the_virtio_vsock for every skb.
> 
> Does the assign path need a similar step, along with purging the queued
> skbs of the sockets it resets?
> 
> [ ... ]

No, the skb was enqueued at a time when the socket had device access, so
this completely fine. Perhaps the commit msg could more carefully
explain that the reset prevents the socket from enqueuing *more* pkts.

Best,
Bobby
