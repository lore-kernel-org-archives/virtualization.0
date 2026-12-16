Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449151;
	b=RyDMgE7n7ahYh7+fVQpUy0+hCpPpXdaXYtE4iJAhWBO1Nhfc4y0iB/wsXiuz2PvDsxpE
	 K567pJINbTLSr73CmD5UpEwmhmukmkPuBkeJcx54oyNej7SUw3SBNhWIQwesZgmekF2Wq
	 RYoAFwgRGgpxNg048frsQaZ7n9dQfFQaZ9eeCAVGumtGXgHNkmL6+4d0ZFsp67H2rxWXE
	 E7hBHAk8eJgTYDf9Vl2p4YEbzO1I+74JD+LkT11vTo1UHYdhQH9dOcHnGqs7L32lWhez0
	 +nIjVlcDSoGT7gtHNV7xMkisSsLFbnKj5GiHToj9ATM6TD1CZjO0ZMGxH0QCNgkRVDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=bhAM+a7/TY4yP/diD24CaKz+1PUr16+wvB2NIVFjGGg=;
	b=BLGFgfs72N8sHoZVCeqt0UB1fX861uTeKDnHEUg4pC74nAuF3lZEm1kp01kBpcuOb3P9
	 GA1+AiNYrv3SzmJWNfDWZWO8x0Dobl7Dp2DYgSW16kIWzl4lua+Ul1XoBYqpgWR7IY8Zd
	 YX4BepGR44Yix1j1317gr8nH4Eu+0oz/4jiV2a8zFtk5KFmNo/2Myi8vRM6udfwILtUtJ
	 uf0G4NA6DRAxy74v/19ZG+kzXydikzNra9cu5Gk0HFz9HX7S0XzMt8EvNfRL2pEgcg+d6
	 2OBsz13rYB81wA9ETVudCucxtcpWwpvwIwV0eKs6B5+SCfifUS2+O2z10823YDoICSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HQleBm1N;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2DF606A31D;
	Wed, 16 Dec 2026 19:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD2DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HQleBm1N
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGH1m8K2441147;
	Wed, 16 Dec 2026 11:25:49 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=bhAM+a7/TY4
	yP/diD24CaKz+1PUr16+wvB2NIVFjGGg=; b=HQleBm1NA93Wn4wL2gJgQcfCvb+
	NgO0xr8J0SgP38cd3qK2m+BsoBtpOwAbWAP0bBSC3Oo+SzCfv1jRl8h9GHP+8RET
	UpgyCdN/9s+GOXxVd8EXO/KXLf/0VuGx0UCzqDMHVDS9WWNpfX+AWSb+f0CHDthm
	JVz60SGUVpI8/NYu8Td3AdN2lpkzOXkjh806aYicZMm4z8e6ZvNZDckKAYat4l4i
	soI5k21nRsRC7+VW8MTJtBFnPSiZEj5DbWJLVmi+cwuT5a/iVxj4Jowj9f6HCGJP
	dD5c9QTP1mwYFety7oWlh8f3TrDsqD9shiWUJyQi8kfVNnw6+WZc3LbEueA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk59g3gch-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 16 Dec 2026 11:25:49 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1b::30) by mail.thefacebook.com
 (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Wed, 16 Dec
 2026 19:25:47 +0000
Date: Wed, 16 Dec 2026 11:25:46 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <virtualization@lists.linux.dev>, <kvm@vger.kernel.org>,
        "Michael S.
 Tsirkin" <mst@redhat.com>,
        Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH net-next v9 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
Message-ID: <ayLlun2CgD75P285@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <20261214-vsock-guest-ns-v9-4-6b4dce2b822a@meta.com>
 <sashiko-outbox-271962@kernel.org>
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
In-Reply-To: <sashiko-outbox-271962@kernel.org>
X-Authority-Analysis: v=2.4 cv=cdhHPXDM c=1 sm=1 tr=0 ts=6b22e5bd cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22 a=VwQbUJbxAAAA:8
 a=VabnemYjAAAA:8 a=Y_phxeNpCajFZyDslM0A:9 a=CjuIK1q_8ugA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: TRXbeul4enyu0fZ9Eee7ds2VKpI_Op8S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NyBTYWx0ZWRfX7+NQpl4Y3atu
 Pll8nqv+Z4orcPd6000VUGgavf8X4C19DTNJKWXoOHjSgB0x+poPCPbVXUAkyDd+uUWXGzOPtXl
 7kNgxQWX+ReWXiXrXbxpKNV/ggrU9kj2/vYvM6guzL68w3ZJ9Tq2rRixdl4aD8oVS6vaPJlpCcu
 9IRBsldKJn0nz2xqqgbB2z0IwQH22m5UFB209HfiYbikN0izM/xYx93+4B1NV7XPAfpLv5qhO6K
 V0pyP+4wDVnEefsgDYWlQ9DuMvwRXEaB0h45ZqFA6lxhV78V2BzkGLWXo9rcRfJT3ZKQpJa3GBd
 gMm60/faZqbC4BpgFbGPIZrvNLTfwvZp7mOWmsYWFE4UTsyGhckt2CND0CiwtXH5g+BfywgmXjO
 bQ/QCMjQMezKV7D/T9GT6wziAaiXRKiUAREimaqPFB+B2d+TXqMFAYr5i2YwhGA7N7TM0Q7psBX
 hw83edDy8WKM/1YQpXQ==
X-Proofpoint-GUID: TRXbeul4enyu0fZ9Eee7ds2VKpI_Op8S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NyBTYWx0ZWRfXxVPdMtlL9hEg
 RGC+QsJtA4p6Y///Kdgogv2WWeNMOS6cw3x3oE/e7M+Vqjphn3wTEGpdpknmgQ5ie//8A5eKFt/
 1ZZ4EIAc/BEG+6LkQEVEROnEfsKK5Rg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01

On Wed, Dec 16, 2026 at 03:24:00AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] vsock: vsock_g2h_reset_unreachable_sk() TCP_CLOSE races with
>   vsock_connect()
> - [Low] vsock: vsock_g2h_net_assign() sends reply before swapping netns
>   and resetting
> --
> 
> commit 571112706689a3e91e24553eef7209503c99df81
> Author: Bobby Eshleman <bobbyeshleman@meta.com>
> 
> vsock: add a netlink command to assign the g2h device to a netns
> 
> This commit adds the vsock generic netlink family with
> VSOCK_CMD_DEV_NETNS_SET and VSOCK_CMD_DEV_NETNS_GET to assign the
> guest-to-host vsock device to a specific network namespace and reset
> connected sockets that can no longer reach it.
> 
> Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> 
> > diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> > index 649bdf48d03bd..ed6df54643660 100644
> > --- a/net/vmw_vsock/af_vsock.c
> > +++ b/net/vmw_vsock/af_vsock.c
> 
> [ ... ]
> 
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
> 
> [Severity: Medium]
> As reported by Michal Luczaj on v4 [1], can setting sk->sk_state to
> TCP_CLOSE here race with a waking vsock_connect() and reset sock->state back
> to SS_UNCONNECTED while vsk is still linked in vsock_connected_table?
> 
> CPU0                              CPU1
> vsock_connect()
>   release_sock(sk)
>   schedule_timeout()
>                                   virtio_transport_recv_connecting()
>                                     vsock_maybe_set_connected(vsk)
>                                       sk_state = TCP_ESTABLISHED
>                                       __vsock_insert_connected(vsk)
>                                     sock->state = SS_CONNECTED
>                                   vsock_g2h_net_assign()
>                                     vsock_g2h_reset_unreachable_sk(sk)
>                                       sk->sk_state = TCP_CLOSE
>                                       sk->sk_err = ECONNRESET
>   lock_sock(sk)
>   sk_state != ESTABLISHED/CLOSING
>   sock_error(sk) -> -ECONNRESET
>   sock->state = SS_UNCONNECTED  <-- still in vsock_connected_table

vsock_connect_close() prevents this from happening. CPU1 sets state ==
SS_CONNECTED, so vsock_connect_close() will not change this to
SS_UNCONNECTED.

> 
> Because vsock_g2h_reset_unreachable_sk() writes TCP_CLOSE without
> lock_sock(sk), this can happen either before or after vsock_connect()
> reacquires lock_sock(sk).  vsock_connect() only treats TCP_ESTABLISHED and
> TCP_CLOSING as already connected, so it falls into the error path and sets
> sock->state back to SS_UNCONNECTED (or on signal or timeout, also calls
> vsock_transport_cancel_pkt() on queued OP_RW skbs without updating
> vvs->bytes_unsent).
> 
> A second connect() on the socket then either reuses transport_g2h and
> double-adds vsk->connected_table in __vsock_insert_connected(), corrupting
> vsock_connected_table and leaking a sock_hold() reference, or switches
> transports and frees vsk->trans via virtio_transport_destruct() while TX
> skbs are still in flight for virtio_transport_consume_skb_sent(), causing a
> NULL pointer dereference or use-after-free.
> 
> [ ... ]

As above, a second connect() will see state == SS_CONNECTED and return
-EISCONN as expected.

> 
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
> 
> [Severity: Low]
> As reported by Stefano Garzarella on v4 [2], should genlmsg_reply() be
> called after vsock_g2h_net_swap() and vsock_for_each_connected_socket()
> complete?
> 
> genlmsg_reply() immediately queues the reply and wakes userspace readers via
> __netlink_sendskb(), so a concurrent reader can observe
> VSOCK_CMD_DEV_NETNS_SET as complete while RCU readers still see the old
> namespace and unreachable sockets are still established.  Sending the reply
> before the swap also lets a full receive buffer (-EAGAIN) abort the move
> after peernet2id_alloc() already allocated an nsid.
> 
> Since vsock_g2h_net_swap() and the reset sweep cannot fail, moving
> genlmsg_reply() after releasing vsock_register_mutex avoids both.

Sounds good, will do.

Will wait for human review before revising.

Best,
Bobby
