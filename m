Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814410;
	b=Qfi/rFeYrzeSZI8JG24S7zFALfVwmEFjJ/uANNizsGlTGFLtwQ349YAaVIps+2e08r4E
	 QwfmWFewQwU0e4+/DuRLZu80AXeO5zrr0n0cB0Tjx/y4cXEomIDyB7RnvYuS3qgAniS16
	 LvaGlgQRabpiRDAvrilsN87G7gonDAMK08DsNfo6DnNO4izbKcS7Lv93Lg5aJTZFs4rVz
	 PvKajJbYv2IvbfWaH/yVKtatep4VNRqzYFbWkQbUzZnpapl6WQf7TnbZerUn3mdLbEQ6o
	 GMYMk+vsNR3QCRF2rsv1hXC5vOyAlw2rMfobgpKaiO095Oq6COb2nWU4/tMlzhvtEUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uari5lT/i+pzvvn8AguGJoAGtPHWvWnHazoNpcNM7xg=;
	b=F+h42CnCsuMc3KZ0fXgBULRTm4AZIIgqZWhjhreSxffoXjZ3Cwxws6c5WlMxNJv5k1kp
	 89DxqhKvB97AlvUhuy8ABY4/FvQfU8jACQmDJ1XAF1fQUcvKJ7GWyl9F+8Ja5UqdxjBc0
	 aG+OSXdQUvfrkVvzR47XYcMiYAegk78bA65w62PJdB3508TBDMu2SlZj6LqoasyM9n/Si
	 O3HMO+wl4s/jNw2RondbP1Mx9D4pPjw3fL743ZoGKa1tW+zY6sL/olNMkAfkiUaJ8g/Ne
	 5aupiaQjNjNmnf/zM/HBeve4kigMTi/rkWgaORsCtEez5pj6dlHHotNJj3HqF5CwFyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Coev2sXl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A312B606A32F
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 11:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A312B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Coev2sXl
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-920fed989b2so8227976d6.2
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 03:06:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796814408; cv=none;
        d=google.com; s=arc-20260327;
        b=ctoZeW7JHPIPpVYQ99+xbVzOY7yBiIRoyZ/C6NoMyctsWR5J4HsxbBvRRMXowAZsuF
         s/YMt8zJoMPY2wdt1aiF1v+Rxc1t/v65R0PBcXKTSbpvtB2L0Zy/tgokUfDRQixRY1J/
         JVmUxkkXYYnH8WfLfVGX+H1qydV2mHw4Eq5e2qVW4wS5CWXqR6EWvSa28fHTF1QJsR5a
         IHeSreQjPzRofriiLETFFCag2KSZ5Th1hcjs6Uy4G+LKQBSfaVp9AYJjFAJcJXlAHKF5
         VdAhpy/EGnWW1hNelxpztw7ygLSrISsohWiKzXIK9+JUSHdJiisn776MCOwOZf+i6jmz
         o50w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uari5lT/i+pzvvn8AguGJoAGtPHWvWnHazoNpcNM7xg=;
        fh=h0EOWWFq8G3BUj1RdRqTvvZ5wvo8KY8eNiuTjOazEYQ=;
        b=FlGlM8ajS64JxVrmW2Bz+gdp1wINk6eIKhWulSRRSD7/5Ci4R0DIcDTjFJOrlVNzqd
         FJeATRgnJJcYZXIsuQVqxm48L1jdNeoYGZEHks1PMj8Q0s98WiMUJhTrqchfgaILjL7S
         +R4GV0Q2FTrjWGz/jvhpeXE9yxAvcx1Eg/eOPBZEsg6E0NyxCFqebPr+1NaEs7mXnBbG
         ZC8+rqyT3jaKf91HGeamSXP7HDN0sFXkNTMCz4wjTfsaMA58iv0smldQBQgnSfuIU+eV
         4NFiMaDGJKDW5gcVUVgxB8tYgTXhoCO9mvPO8zU3Rq0hc66/gM9YANy3hmmNl9TDEzkN
         d8iQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814408; x=1797419208; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uari5lT/i+pzvvn8AguGJoAGtPHWvWnHazoNpcNM7xg=;
        b=Coev2sXldpR5QHGVLzVel3IeqctmnDpqzpbmtttbmoJRfulnX+0uoRY3pkOA3WDD9H
         C4gC8JGH5vQ5WRDe+ftwExVOaoOyh3QYyW1puLE1gWGQeNxvjtO7c4CdwA+bHARQt7d9
         NvDdkgsb+FmGfuyHQv2hbx8BhmWKJ7IebgpS3rtc/MEO10FDBYlr+bPhKJRiPlX5soAK
         Rgly2p1GIhgVsB32NeZxDd2GHUv+Ni9d617deDyt0zF+S5jcvHJcd08T2nyizBu+UUW3
         rFsHqjNa1NbPrhkUt/2uzV5djDTCfUY91u5fnINa/boIjQKlXES4kzbeZlRn+6gwX4qf
         0HUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814408; x=1797419208;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uari5lT/i+pzvvn8AguGJoAGtPHWvWnHazoNpcNM7xg=;
        b=TsA8zgtEXlKCmm1LXqGoB0nyf0vjelVb8eVHzlJRGUPfgwRCYu2P2NSBlmgbqeca3u
         eIV97x3S8YCGhVTx9ys6qbiba6dKCZC+Ms2lU2HurSdXiOzoIV2ZWBS7qDJ/JsI6X7Kh
         1px2L/QqYcHnZYvDnZoL33T1IKAJ2YGcv2UNAcXU9M3FKsba6PNt81U3RFte6A0v0Zhf
         S1s5VQZwSzwE/mbdHSA+nNd1GQ5pzYVeBCTGunf8vVeWaG+7lr4TMbCrthBBV+dDJ0GP
         qUMMKuL+HxkzPzXikNwuO5shiTsAX10vUthXKSW4rbkHplin6n2AN5UeIFRoiwtBD2oe
         8cfQ==
X-Forwarded-Encrypted: i=1; AL+hErEjIr+RacUEEycNlPOXqK8+9j4TjUxsM3Nl8j/3IMu4l1sc2dA63ncr90H32lB3+QQX860GN5TM3EkgFgrFqw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGmZeyywrIFc7g2nHiYT1bNZhC8CloB1Lw4s9l/S4xChr8DkXL+
	DZmeibbI3APEWBOD1QVL0l+Xi3LoxxH+/b3qGcDo0sYKPUxlViQmKoac8RXh9E7O9he6hYXYfZg
	GDncumk5yU2tLLg5k9hA3JIangaAXvCE=
X-Gm-Gg: AZFdTZfMGn1vtF5jysckXAmd4bvW+UoW3I/9X43XluPQPKqhBQyz9k/3DnlD++LRNP/
	XtYyRqIaEUUJMGf8igqXwk0DBjw8gHx96gBZVcKsqm8osSMf5A7wnl+gFdr04LgAU/KxYsnwtMK
	m65h+BtMZVGPqYimJDjhFHwcCSzaZoO3IKiUHzyivEG1/7c71BnxZeFEV4XfjsgNZCTYhUizhb+
	IP78cnpyKSIgv+exI/p++9fGtiDllVSXlLQmyp6mySNM1sYp+z1Xvu+N78ZuAOC0zzFG2M0TAfM
	PK0IVu0bSsyLK95t6xwaH67R0BvE8iRmX6suaeUOKouoDejeztlA3+oZcwOcdeabKqAtys277kQ
	MXTl2sVkRgcRS9uRGG2XZcwf42LcqAyiGcPbVAAmEZr0DrqBC82rQOuBkd8qEtdlFiz+U1Q==
X-Received: by 2002:a05:6214:1c0e:b0:921:91b0:b664 with SMTP id
 6a1803df08f44-923c36f66e8mr30644006d6.32.1796814407795; Wed, 09 Dec 2026
 03:06:47 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204151103.113676-1-physicalmtea@gmail.com>
 <20261204151103.113676-3-physicalmtea@gmail.com> <axigdEXS9MBxHx0j@devvm29614.prn0.facebook.com>
In-Reply-To: <axigdEXS9MBxHx0j@devvm29614.prn0.facebook.com>
From: Jia Jia <physicalmtea@gmail.com>
Date: Wed, 9 Dec 2026 19:06:10 +0800
X-Gm-Features: Aa3M54pZNAC4avX-7uXW3xcHZcQDY7ieQ3twJsOXukExvqF9pGqJtqpyqSvntHk
Message-ID: <CAJwVaMJpN+vVD10XmujCfYr7r0RnpzQkZ-A1dNf97HtHm2DtUg@mail.gmail.com>
Subject: Re: [PATCH net-next v7 2/2] vsock/virtio: amortize RX socket locking
 for stream packets
To: Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> On Fri, Dec 04, 2026 at 03:11:03PM +0000, Jia Jia wrote:
> > The virtio-vsock RX worker looks up a socket and takes its lock for every
> > packet. Retain the connected lookup reference and socket lock across a
> > bounded run of STREAM/RW packets for one established socket.
> >
> > Reuse the locked socket while packets match the same flow. Finish the
> > batch on a malformed packet, flow change, non-RW traffic, or a change to
> > the socket state or transport. A connected lookup miss falls back to the
> > existing receive path, which can still find a bound socket.
> >
> > Limit an uninterrupted socket-lock ownership interval to 64 packets. The
> > limit uses VHOST_NET_BATCH as a reference; it is a policy choice rather
> > than a protocol limit.
> >
> > Beyond this limit, a larger batch would only further amortize socket
> > lookup and lock/unlock operations, while virtqueue work, validation,
> > tracing, skb ownership, credit update, and queueing remain per-packet. I
> > therefore expect diminishing returns while the uninterrupted socket-lock
> > interval continues to grow, but I have not measured larger limits yet.
> >
> > Only the guest virtio RX worker is changed. The benchmark exercises the
> > host-sender-to-guest-receiver direction, where this worker is on the
> > receive path. I have not measured the corresponding worker and socket-lock
> > overhead in vhost-vsock or vsock_loopback, and they use different worker
> > and locking models. Leave those paths unchanged pending separate policy
> > and validation. I plan to evaluate vhost-vsock separately as follow-up
> > work.
> >
>
> [...]
>
> >
> > diff --git a/include/linux/virtio_vsock.h b/include/linux/virtio_vsock.h
> > index f91704731057e..6eb3167c7ec8b 100644
> > --- a/include/linux/virtio_vsock.h
> > +++ b/include/linux/virtio_vsock.h
> > @@ -282,6 +282,28 @@ void virtio_transport_destruct(struct vsock_sock *vsk);
> >
> >  void virtio_transport_recv_pkt(struct virtio_transport *t,
> >                              struct sk_buff *skb, struct net *net);
> > +
> > +/*
> > + * Initialize a batch to zero before use. A non-empty batch owns @sk's socket
> > + * lock and the reference returned by vsock_find_connected_socket_net(). The
> > + * caller retains both until it calls virtio_transport_rx_batch_finish(). An
> > + * empty batch owns neither.
> > + */
> > +struct virtio_transport_rx_batch {
> > +     struct sock *sk;
> > +     unsigned int pkts;
> > +};
>
> Now that this is only two fields, I think we should just use plain
> variables.
>

Makes sense. I'll drop struct virtio_transport_rx_batch and use plain
batch_sk and batch_pkts variables in v8.

> > +
> > +static inline bool
> > +virtio_transport_rx_batch_empty(const struct virtio_transport_rx_batch *batch)
> > +{
> > +     return !batch->sk;
> > +}
> > +
> > +void virtio_transport_recv_pkt_batch(struct virtio_transport *t,
> > +                                  struct sk_buff *skb, struct net *net,
> > +                                  struct virtio_transport_rx_batch *batch);
> > +void virtio_transport_rx_batch_finish(struct virtio_transport_rx_batch *batch);
> >  void virtio_transport_inc_tx_pkt(struct virtio_vsock_sock *vvs, struct sk_buff *skb);
> >  u32 virtio_transport_get_credit(struct virtio_vsock_sock *vvs, u32 wanted);
> >  void virtio_transport_put_credit(struct virtio_vsock_sock *vvs, u32 credit);
> > diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
> > index 4f9aa9c4c3aa5..9af85712bd387 100644
> > --- a/net/vmw_vsock/virtio_transport.c
> > +++ b/net/vmw_vsock/virtio_transport.c
> > @@ -633,6 +633,7 @@ static void virtio_transport_rx_work(struct work_struct *work)
> >  {
> >       struct virtio_vsock *vsock =
> >               container_of(work, struct virtio_vsock, rx_work);
> > +     struct virtio_transport_rx_batch batch = {};
> >       struct virtqueue *vq;
> >
> >       mutex_lock(&vsock->rx_lock);
> > @@ -666,6 +667,7 @@ static void virtio_transport_rx_work(struct work_struct *work)
> >                       /* Drop short/long packets */
> >                       if (unlikely(len < sizeof(*hdr) ||
> >                                    len > virtio_vsock_skb_len(skb))) {
> > +                             virtio_transport_rx_batch_finish(&batch);
> >                               kfree_skb(skb);
> >                               continue;
> >                       }
> > @@ -673,6 +675,7 @@ static void virtio_transport_rx_work(struct work_struct *work)
> >                       hdr = virtio_vsock_hdr(skb);
> >                       payload_len = le32_to_cpu(hdr->len);
> >                       if (unlikely(payload_len > len - sizeof(*hdr))) {
> > +                             virtio_transport_rx_batch_finish(&batch);
> >                               kfree_skb(skb);
> >                               continue;
> >                       }
> > @@ -685,11 +688,13 @@ static void virtio_transport_rx_work(struct work_struct *work)
> >                       /* Force virtio-transport into global mode since it
> >                        * does not yet support local-mode namespacing.
> >                        */
> > -                     virtio_transport_recv_pkt(&virtio_transport, skb, NULL);
> > +                     virtio_transport_recv_pkt_batch(&virtio_transport, skb,
> > +                                                     NULL, &batch);
> >               }
> >       } while (!virtqueue_enable_cb(vq));
> >
> >  out:
> > +     virtio_transport_rx_batch_finish(&batch);
> >       if (vsock->rx_buf_nr < vsock->rx_buf_max_nr / 2)
> >               virtio_vsock_rx_fill(vsock);
> >  out_nofill:
> > diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> > index bebf63115b263..66ba3d0acc249 100644
> > --- a/net/vmw_vsock/virtio_transport_common.c
> > +++ b/net/vmw_vsock/virtio_transport_common.c
> > @@ -33,6 +33,12 @@
> >  #define MAX_COLLAPSE_LEN \
> >       SKB_MAX_ORDER(VIRTIO_VSOCK_SKB_HEADROOM, PAGE_ALLOC_COSTLY_ORDER)
> >
> > +/*
> > + * Bound the number of packets processed while an RX worker owns a socket
> > + * lock. The 64-packet policy uses VHOST_NET_BATCH as a reference.
> > + */
> > +#define VIRTIO_TRANSPORT_RX_BATCH_MAX_PKTS   64
> > +
> >  static void virtio_transport_cancel_close_work(struct vsock_sock *vsk,
> >                                              bool cancel_timeout);
> >  static s64 virtio_transport_has_space(struct virtio_vsock_sock *vvs);
> > @@ -1787,10 +1793,46 @@ virtio_transport_find_socket(struct sockaddr_vm *src,
> >       return sk;
> >  }
> >
> > +static bool
> > +virtio_transport_recv_pkt_set_owner(struct sk_buff *skb, struct sock *sk)
> > +{
> > +     if (skb_set_owner_sk_safe(skb, sk))
> > +             return true;
> > +
> > +     WARN_ONCE(1, "receiving vsock socket has sk_refcnt == 0\n");
> > +     return false;
> > +}
> > +
> > +/* The caller holds sk's socket lock. */
> > +static bool
> > +virtio_transport_rx_batch_can_continue(struct virtio_transport *t,
> > +                                    struct sock *sk)
> > +{
> > +     struct virtio_vsock_sock *vvs;
> > +     struct vsock_sock *vsk;
> > +
> > +     vsk = vsock_sk(sk);
> > +     vvs = vsk->trans;
> > +
> > +     /*
> > +      * Keep a connected lookup reference only for the established
> > +      * STREAM path. Sockets outside ESTABLISHED can change table membership;
> > +      * a completed or reassigned socket must resume the per-packet path.
> > +      */
> > +     if (sk->sk_state != TCP_ESTABLISHED ||
> > +         sk->sk_type != SOCK_STREAM ||
> > +         sock_flag(sk, SOCK_DONE) ||
> > +         vsk->transport != &t->transport || !vvs)
> > +             return false;
> > +
> > +     return true;
> > +}
> > +
> >  /*
> > - * The caller holds sk's socket lock.
> > + * The caller holds sk's socket lock. Return false if socket/source validation
> > + * rejects the packet.
> >   */
> > -static void
> > +static bool
> >  virtio_transport_recv_pkt_locked(struct virtio_transport *t,
> >                                struct sk_buff *skb, struct sock *sk,
> >                                struct net *net)
> > @@ -1813,7 +1855,7 @@ virtio_transport_recv_pkt_locked(struct virtio_transport *t,
> >            !vsock_check_source(vsk, &t->transport, &src))) {
> >               (void)virtio_transport_reset_no_sock(t, skb, net);
> >               kfree_skb(skb);
> > -             return;
> > +             return false;
> >       }
> >
> >       space_available = virtio_transport_space_update(sk, skb);
> > @@ -1846,6 +1888,8 @@ virtio_transport_recv_pkt_locked(struct virtio_transport *t,
> >               kfree_skb(skb);
> >               break;
> >       }
> > +
> > +     return true;
> >  }
> >
> >  /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
> > @@ -1892,10 +1936,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
> >               goto free_pkt;
> >       }
> >
> > -     if (!skb_set_owner_sk_safe(skb, sk)) {
> > -             WARN_ONCE(1, "receiving vsock socket has sk_refcnt == 0\n");
> > +     if (!virtio_transport_recv_pkt_set_owner(skb, sk))
> >               goto free_pkt;
> > -     }
> >
> >       lock_sock(sk);
> >       virtio_transport_recv_pkt_locked(t, skb, sk, net);
> > @@ -1912,6 +1954,144 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
> >  }
> >  EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt);
> >
> > +/*
> > + * Release an active RX batch. A non-empty batch holds the socket lock and the
> > + * reference returned by vsock_find_connected_socket_net(). An empty batch
> > + * holds neither.
> > + */
> > +void virtio_transport_rx_batch_finish(struct virtio_transport_rx_batch *batch)
> > +{
> > +     struct sock *sk = batch->sk;
> > +
> > +     batch->sk = NULL;
> > +     batch->pkts = 0;
> > +
> > +     if (!sk)
> > +             return;
> > +
> > +     release_sock(sk);
> > +     sock_put(sk);
> > +}
> > +EXPORT_SYMBOL_GPL(virtio_transport_rx_batch_finish);
> > +
> > +static bool
> > +virtio_transport_rx_batch_matches(const struct virtio_transport_rx_batch *batch,
> > +                               const struct sockaddr_vm *src,
> > +                               const struct sockaddr_vm *dst,
> > +                               struct net *net)
> > +{
> > +     struct vsock_sock *vsk = vsock_sk(batch->sk);
> > +
> > +     /* The connected table is keyed by peer address and local port. */
> > +     return vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> > +            dst->svm_port == vsk->local_addr.svm_port &&
> > +            vsock_net_check_mode(sock_net(batch->sk), net);
> > +}
>
> Since this is the same expression as used by
> __vsock_find_connected_socket_net(), maybe rename this to
> `vsock_connected_match()` and reuse in both places (w/ a refactor patch
> preceding this one)?
>

Agreed. I'll add a small prep patch introducing vsock_connected_match()
and reuse it in both __vsock_find_connected_socket_net() and the batch
path.

> > +
> > +static void
> > +virtio_transport_rx_batch_process(struct virtio_transport *t,
> > +                               struct sk_buff *skb, struct net *net,
> > +                               struct virtio_transport_rx_batch *batch,
> > +                               const struct sockaddr_vm *src,
> > +                               const struct sockaddr_vm *dst)
> > +{
> > +     struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
> > +
> > +     trace_virtio_transport_recv_pkt(src->svm_cid, src->svm_port,
> > +                                     dst->svm_cid, dst->svm_port,
> > +                                     le32_to_cpu(hdr->len),
> > +                                     le16_to_cpu(hdr->type),
> > +                                     le16_to_cpu(hdr->op),
> > +                                     le32_to_cpu(hdr->flags),
> > +                                     le32_to_cpu(hdr->buf_alloc),
> > +                                     le32_to_cpu(hdr->fwd_cnt));
> > +
> > +     if (!virtio_transport_recv_pkt_set_owner(skb, batch->sk)) {
> > +             virtio_transport_rx_batch_finish(batch);
> > +             kfree_skb(skb);
> > +             return;
> > +     }
> > +
> > +     if (!virtio_transport_recv_pkt_locked(t, skb, batch->sk, net) ||
> > +         !virtio_transport_rx_batch_can_continue(t, batch->sk)) {
> > +             virtio_transport_rx_batch_finish(batch);
> > +             return;
> > +     }
> > +
> > +     if (++batch->pkts >= VIRTIO_TRANSPORT_RX_BATCH_MAX_PKTS)
> > +             virtio_transport_rx_batch_finish(batch);
> > +}
> > +
> > +void virtio_transport_recv_pkt_batch(struct virtio_transport *t,
> > +                                  struct sk_buff *skb, struct net *net,
> > +                                  struct virtio_transport_rx_batch *batch)
> > +{
> > +     struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
> > +     struct sockaddr_vm src, dst;
> > +     struct sock *sk;
> > +
> > +     /*
> > +      * Batch only STREAM data packets. Control packets can change connection
> > +      * state or send a reply. Keep SEQPACKET on its existing path: its EOM/EOR
> > +      * record-boundary semantics have not been separately evaluated for batching.
> > +      */
> > +     if (le16_to_cpu(hdr->type) != VIRTIO_VSOCK_TYPE_STREAM ||
> > +         le16_to_cpu(hdr->op) != VIRTIO_VSOCK_OP_RW) {
> > +             virtio_transport_rx_batch_finish(batch);
> > +             goto recv_pkt;
> > +     }
> > +
> > +     vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
> > +                     le32_to_cpu(hdr->src_port));
> > +     vsock_addr_init(&dst, le64_to_cpu(hdr->dst_cid),
> > +                     le32_to_cpu(hdr->dst_port));
> > +
> > +     if (!virtio_transport_rx_batch_empty(batch)) {
> > +             if (!virtio_transport_rx_batch_matches(batch, &src, &dst, net)) {
> > +                     virtio_transport_rx_batch_finish(batch);
> > +             } else if (!virtio_transport_rx_batch_can_continue(t, batch->sk)) {
> > +                     virtio_transport_rx_batch_finish(batch);
> > +                     goto recv_pkt;
> > +             }
> > +     }
> > +
> > +     if (!virtio_transport_rx_batch_empty(batch)) {
> > +             virtio_transport_rx_batch_process(t, skb, net, batch, &src, &dst);
> > +             return;
> > +     }
> > +
> > +     sk = vsock_find_connected_socket_net(&src, &dst, net);
> > +     if (!sk) {
> > +             /*
> > +              * A connected lookup miss can still match a bound socket in
> > +              * virtio_transport_recv_pkt().
> > +              */
> > +             goto recv_pkt;
> > +     }
> > +
> > +     if (virtio_transport_get_type(sk) != le16_to_cpu(hdr->type)) {
> > +             /* Let the regular receive path send the type-mismatch reset. */
> > +             sock_put(sk);
> > +             goto recv_pkt;
> > +     }
> > +
> > +     lock_sock(sk);
> > +     if (!virtio_transport_rx_batch_can_continue(t, sk)) {
> > +             /* State or transport changes keep the regular lookup path. */
> > +             release_sock(sk);
> > +             sock_put(sk);
> > +             goto recv_pkt;
> > +     }
> > +
> > +     batch->sk = sk;
> > +     virtio_transport_rx_batch_process(t, skb, net, batch, &src, &dst);
> > +     return;
> > +
> > +recv_pkt:
> > +     virtio_transport_recv_pkt(t, skb, net);
> > +}
> > +EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt_batch);
> > +
> >  /* Remove skbs found in a queue that have a vsk that matches.
> >   *
> >   * Each skb is freed.
>
> I find all of the new helpers really hard to reason about... I'd much
> rather see clearly that a non-NULL sk means that batch processing is
> active, and NULL sk means we're restarting (for example), rather than
> having to scroll back up and remind myself what the function actually
> means.
>
> Here's a refactoring (untested, and I think missing the skb owner helper
> definition) closer to what I have in mind and that I think reflects the
> pre-existing code style better, and consequently comes out easier to
> read IMHO. Feel free to use/borrow if inclined:
>

Thank you for taking the time to write up such a concrete
proposal. I'll refactor v8 using this flattened structure. Thanks again!

>
> ---- 1/3: vsock: factor out connected socket matching ----
>
> diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
> index 5549298c1ec6..ec7c2e9e465a 100644
> --- a/include/net/af_vsock.h
> +++ b/include/net/af_vsock.h
> @@ -330,4 +330,14 @@ static inline bool vsock_net_check_mode(struct net *ns0, struct net *ns1)
>          */
>         return mode0 == VSOCK_NET_MODE_GLOBAL && mode0 == mode1;
>  }
> +
> +static inline bool vsock_connected_match(struct vsock_sock *vsk,
> +                                        struct sockaddr_vm *src,
> +                                        struct sockaddr_vm *dst,
> +                                        struct net *net)
> +{
> +       return vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> +              dst->svm_port == vsk->local_addr.svm_port &&
> +              vsock_net_check_mode(sock_net(sk_vsock(vsk)), net);
> +}
>  #endif /* __AF_VSOCK_H__ */
> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 44cee7451955..52640f7e1556 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -324,13 +324,8 @@ __vsock_find_connected_socket_net(struct sockaddr_vm *src,
>
>         list_for_each_entry(vsk, vsock_connected_sockets(src, dst),
>                             connected_table) {
> -               struct sock *sk = sk_vsock(vsk);
> -
> -               if (vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> -                   dst->svm_port == vsk->local_addr.svm_port &&
> -                   vsock_net_check_mode(sock_net(sk), net)) {
> -                       return sk;
> -               }
> +               if (vsock_connected_match(vsk, src, dst, net))
> +                       return sk_vsock(vsk);
>         }
>
>         return NULL;
>
> ---- 3/3: vsock/virtio: amortize RX socket locking for stream packets ----
>
> diff --git a/include/linux/virtio_vsock.h b/include/linux/virtio_vsock.h
> index f91704731057..214cee9cabbf 100644
> --- a/include/linux/virtio_vsock.h
> +++ b/include/linux/virtio_vsock.h
> @@ -282,6 +282,9 @@ void virtio_transport_destruct(struct vsock_sock *vsk);
>
>  void virtio_transport_recv_pkt(struct virtio_transport *t,
>                                struct sk_buff *skb, struct net *net);
> +bool virtio_transport_recv_pkt_batch(struct virtio_transport *t,
> +                                    struct sk_buff *skb, struct net *net,
> +                                    struct sock **batch_sk);
>  void virtio_transport_inc_tx_pkt(struct virtio_vsock_sock *vvs, struct sk_buff *skb);
>  u32 virtio_transport_get_credit(struct virtio_vsock_sock *vvs, u32 wanted);
>  void virtio_transport_put_credit(struct virtio_vsock_sock *vvs, u32 credit);
> diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
> index 4f9aa9c4c3aa..9c9b1f24da9e 100644
> --- a/net/vmw_vsock/virtio_transport.c
> +++ b/net/vmw_vsock/virtio_transport.c
> @@ -22,6 +22,8 @@
>  #include <linux/mutex.h>
>  #include <net/af_vsock.h>
>
> +#define VIRTIO_VSOCK_RX_BATCH_MAX      64
> +
>  static struct workqueue_struct *virtio_vsock_workqueue;
>  static struct virtio_vsock __rcu *the_virtio_vsock;
>  static DEFINE_MUTEX(the_virtio_vsock_mutex); /* protects the_virtio_vsock */
> @@ -633,6 +635,8 @@ static void virtio_transport_rx_work(struct work_struct *work)
>  {
>         struct virtio_vsock *vsock =
>                 container_of(work, struct virtio_vsock, rx_work);
> +       struct sock *batch_sk = NULL;
> +       unsigned int batch_pkts = 0;
>         struct virtqueue *vq;
>
>         mutex_lock(&vsock->rx_lock);
> @@ -685,11 +689,42 @@ static void virtio_transport_rx_work(struct work_struct *work)
>                         /* Force virtio-transport into global mode since it
>                          * does not yet support local-mode namespacing.
>                          */
> -                       virtio_transport_recv_pkt(&virtio_transport, skb, NULL);
> +                       if (hdr->op != cpu_to_le16(VIRTIO_VSOCK_OP_RW) ||
> +                           hdr->type !=
> +                           cpu_to_le16(VIRTIO_VSOCK_TYPE_STREAM)) {
> +                               if (batch_sk) {
> +                                       release_sock(batch_sk);
> +                                       sock_put(batch_sk);
> +                                       batch_sk = NULL;
> +                                       batch_pkts = 0;
> +                               }
> +
> +                               virtio_transport_recv_pkt(&virtio_transport,
> +                                                         skb, NULL);
> +                               continue;
> +                       }
> +
> +                       if (!virtio_transport_recv_pkt_batch(&virtio_transport,
> +                                                            skb, NULL,
> +                                                            &batch_sk)) {
> +                               batch_pkts = 0;
> +                               continue;
> +                       }
> +
> +                       if (++batch_pkts >= VIRTIO_VSOCK_RX_BATCH_MAX) {
> +                               release_sock(batch_sk);
> +                               sock_put(batch_sk);
> +                               batch_sk = NULL;
> +                               batch_pkts = 0;
> +                       }
>                 }
>         } while (!virtqueue_enable_cb(vq));
>
>  out:
> +       if (batch_sk) {
> +               release_sock(batch_sk);
> +               sock_put(batch_sk);
> +       }
>         if (vsock->rx_buf_nr < vsock->rx_buf_max_nr / 2)
>                 virtio_vsock_rx_fill(vsock);
>  out_nofill:
> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index 7fa0ee93d364..8f7ed22ca849 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -1910,6 +1910,70 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  }
>  EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt);
>
> +bool virtio_transport_recv_pkt_batch(struct virtio_transport *t,
> +                                    struct sk_buff *skb, struct net *net,
> +                                    struct sock **batch_sk)
> +{
> +       struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
> +       struct sockaddr_vm src, dst;
> +       struct sock *sk = *batch_sk;
> +
> +       vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
> +                       le32_to_cpu(hdr->src_port));
> +       vsock_addr_init(&dst, le64_to_cpu(hdr->dst_cid),
> +                       le32_to_cpu(hdr->dst_port));
> +
> +       if (sk && !vsock_connected_match(vsock_sk(sk), &src, &dst, net)) {
> +               release_sock(sk);
> +               sock_put(sk);
> +               *batch_sk = NULL;
> +               sk = NULL;
> +       }
> +
> +       if (!sk) {
> +               sk = vsock_find_connected_socket_net(&src, &dst, net);
> +               if (!sk)
> +                       goto recv_pkt;
> +
> +               if (sk->sk_type != SOCK_STREAM) {
> +                       sock_put(sk);
> +                       goto recv_pkt;
> +               }
> +
> +               lock_sock(sk);
> +               *batch_sk = sk;
> +       }
> +
> +       trace_virtio_transport_recv_pkt(src.svm_cid, src.svm_port,
> +                                       dst.svm_cid, dst.svm_port,
> +                                       le32_to_cpu(hdr->len),
> +                                       le16_to_cpu(hdr->type),
> +                                       le16_to_cpu(hdr->op),
> +                                       le32_to_cpu(hdr->flags),
> +                                       le32_to_cpu(hdr->buf_alloc),
> +                                       le32_to_cpu(hdr->fwd_cnt));
> +
> +       if (!virtio_transport_recv_pkt_set_owner(skb, sk)) {
> +               kfree_skb(skb);
> +               goto release;
> +       }
> +
> +       virtio_transport_recv_pkt_locked(t, skb, sk, net);
> +
> +       return true;
> +
> +release:
> +       release_sock(sk);
> +       sock_put(sk);
> +       *batch_sk = NULL;
> +       return false;
> +
> +recv_pkt:
> +       virtio_transport_recv_pkt(t, skb, net);
> +       return false;
> +}
> +EXPORT_SYMBOL_GPL(virtio_transport_recv_pkt_batch);
> +
>  /* Remove skbs found in a queue that have a vsk that matches.
>   *
>   * Each skb is freed.
>
>
> Best,
> Bobby
