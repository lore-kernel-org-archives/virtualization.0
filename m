Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341508;
	b=4RhpD42LJ7Z1wu40fkGj+5KhuKzgKCeACg4Ah7h/e72OsXi6PCP0pqT8j3g+X3PLgeXJ
	 vXGlmkJvEj4N4DhVeN29MceYvRv8LydtDt1oH9BkrbM8ssozDRXZozmptYbpDqGDiTVd6
	 n3VcsSUh9EtYa7iiyxALPlEihxS0cGB3Hwbm7AlUc31c+Gt38COIcF1JhLU6te02LKviy
	 DsUPAl7oiAe1l9CVmvMNHxfgZYAOz8oay1bF0Q3VZkItucTEfcS7jR4pbGhGM/M0K/aQi
	 3R+/0n74AEGt3r+OLgtB+tUnh2oPAFBmIig8pKIZd4uaehXlhVv6EnXOcKyWF/HUskQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
	b=zpdy8HAIaB1OWu1j1jw/KRP1msJPNVM3AQpoB9TFLM18EBcjdlRYADDembHh6AQ3XRBM
	 zsa2Rn3qIW4JciUnQjXZfiyWNid0pZlkVCjGvNjBommgmmuvEG4HIKDbQYkG23urbOkwp
	 vDH33NDMkYQ1Q/KRg8JUPEri1Ht5DTgJeIV81OXm5SLALVnTZer8UkG5mAC+NMYSDa1aV
	 i4IVbWSdADNdxJMBIaQDX+fGkOp7C1NCoCvpklJ1jKvHw4Y0Bo6yawA4Y3UI2ShaAyRRW
	 G5Cm3vNLL3vodkxtB8WL1cTjdRSYzEkUovvpwdMMFFq/3RYwfHqhl4N0M8xlpTo8LMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLXsbvCX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC01F606A322
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 13:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC01F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLXsbvCX
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56026665960so9028601cf.2
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 05:31:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341506; cv=none;
        d=google.com; s=arc-20260327;
        b=fK9/nluNR+7riCWk004xRAqqenRPjWuJKZwfvHXZhu5UojjMa2TPWFiupz7WML6reG
         5M65/VlFJ3Z1zKjDK1ho+gACrZvok3U6AtbKSoU3UimnZNj9R+8+rRKjnaPxaH+pCuu8
         m4w/krwJrpXTLi5ciOv6NVAgYN+mb2tmfUbqtikgSOUmIzijEX+rBeA1tPlVWqX41Uh2
         9JDeuO8CKQ5EuC1+7VCovtqrXhp/f+RLts8LBzIYJwhg0kmJ15PfhAcGijFK3+/69DXN
         jk7DFXcgxwnv5cqwOO9krI1vGKEYyvUf+lCBESqKSfesmRtmzevXPla8RH2t0qacbG4X
         OT3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        fh=rTsZQUTZJpybbAvTNljczYR6rE99mq47DFjVnQ7VMDE=;
        b=U3IDkkynHaj62qeLYbDQN9BBXSLdZgITaMqSuD60PoRTziBW7fHyZC0EKjpoVqXIiD
         YZlgu3TjgRZSm4ddm8NsYLadJmMZV5smJ+AK7ZDYeCyVbyw9Y2Xw8aFcflYq9lRL8g8e
         ohUY1TuyszG7azp3O/JJyaDyNqqoYsLlmJAr1rtubMD8cljk0P4t+PSpE5N/+IVdrSAt
         onCkki9bD2D+Y6/w8SOJgqLUHFFJw1snjE8V+E+ocXONwgB1eMeV+nfGQA5eacO+nh3h
         gJbYQj0EHootQvFmVckCS3Gnu3dwU+j/m2XvM5fGdUUGgu0tJCLFyneT/YU3492rbsOK
         dUdg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341506; x=1797946306; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        b=KLXsbvCXNG9FhAZng7C3/6LSCrxkbvzbxLndfFeOOt/Qsvr76y9JrmNU5qnfcJz6cV
         yR8B4hkIBEtMUZmaQLKvrqwGqAF6YgDusD8FFCVnSWQB/rdl9rf80WVVACwHK4yMTdoJ
         7zG5DlEkJstpBUlSY091C9czrq9dxP4MIU2d76CXA1rxdEwXbjDwYr/CGh9kneDSuj5k
         tBOVC1/3e2B0LZCWubTGrD38VpWWJddbvZaE1OawJ22DA5NpiE+a06BKBSbhKt/AdqSz
         Oy324s/EF/s24uLQ6hwh8wx79URh7i6X39WGAzLj9EKIJCtpyT0p3DQRJxKu7hpRLijw
         qJqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341506; x=1797946306;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        b=H6TpAzlLmtSqKR/wxADydnS1FpwSTHB1Yh1o0cTQk41sPkAdrXIVUBuQnX+n30x/Sn
         Fj4ZACcc0kBdMzvMJN5DJy/PZaZAoV6N6xebSeOUcd35oxVLk0jPSe/mWbmFvqtDOe1x
         Q5ppwxm6bMSg6Ajs9dDIb+yiAJSFMNVIkpbSr9Iq0y0gitSI7ZRDOZeTcZ+2HkMG4cHp
         GIt0Kdz+HjtWJw/S+6hpLvYChguHchPqfUQhczTIAEpKaSKQ2xBp5MzfyXCXriOViD/F
         Dy5Vo+S6+1UC6tezuTwd/WAZ6rNFKdkf77Js0oPLS+D74whDSt6iuxDriCFuK1GFuClC
         PLoA==
X-Forwarded-Encrypted: i=1; AL+hErEPeMHzhdJcAQ1oDmA7tZ0jtzm1mkLSdqBk82k1zoAqm9O2ifXj4feEpAgrfInqvv6RN6B1kHVHJxdVVsce2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHiXVwNUwNpByKgvUZTWbdvzwy2OD6bgLVb85sE0zZrzx3riXOA
	v2x+6QsLi0Mu5UIsGwotsoS3gcRdBRv0eKgs3DkOZBh25g1ONWQh3WrDiRMs+g4Ck3Zk+IAxG8c
	Vt1YzGrgV+h78+Jv2QgUBgbBtlsF7CHM=
X-Gm-Gg: AZFdTZc8K/VQW7Hb3B950m93U9lxDTFb6s6iEJSjHKoa8U5Vp1lufIV6dOH/SKnVFix
	nboJ7dF3AZ0AwFas0OMArxRBjZh5sVuD3mIhL8os+HQeG9g3bNPeRChfkHpC7vEyMZbHVCfmqgf
	69xPi1IJnKWWPfAZzdc4OOtQaLm2H4S/3jJNiAeiBJOBJJuC7nC3fPj+XYWQJr55CIbX+ynZlEn
	CLu6RVWTN3k7TIabKcBgv3sGdvh9WEhvwNzH3xcKfiUwgINz8ak8NlsNQKZ/ihtBk8pdcfUOAaF
	1Rx4pNbZQTld+UEwhQbVKPsK+CiRi28xjszVVFpozK62gTPfuoXsGqxcaJdsxu1Mk69NbaJdSp9
	0XcoRYQKRA8ezjxpO51KL9Y30PfVl/CJuAlcUt7I5GjgyRce3PZ63FThO0A==
X-Received: by 2002:ac8:6549:0:b0:536:e29:e774 with SMTP id
 d75a77b69052e-55eab5fcb1fmr171719981cf.77.1797341504605; Tue, 15 Dec 2026
 05:31:44 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211025655.17892-4-physicalmtea@gmail.com> <179731547525.3136.9935476033637926237@kernel.org>
In-Reply-To: <179731547525.3136.9935476033637926237@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 21:31:07 +0800
X-Gm-Features: Aa3M54rml-_ZNZGQHJp_xJZiBdcQgY6uQG9HOBXcm91GccA7Sl9C0_cTx1WE930
Message-ID: <CAJwVaMJ3coybfYQq09ZdL67Mn0LCAx=BtpL+aGyBywcpvODBSQ@mail.gmail.com>
Subject: Re: [PATCH net-next v9 3/3] vsock/virtio: amortize RX socket locking
 for stream packets
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com, 
	stefanha@redhat.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] virtio_transport_rx_work() (net/vmw_vsock/virtio_transport.c)
>   now keeps lock_sock() on an established STREAM socket for up to=E2=80=
=A6
> - [Medium] When virtio_transport_rx_work() reaches the 64-packet cap, it
>   calls release_sock(batch_sk) and then, on the next iteration, takes=E2=
=80=A6
> - [Low] When the connected lookup misses,
>   virtio_transport_recv_pkt_batch() runs the same lookup twice.
>
> --
>
> vsock/virtio: amortize RX socket locking for stream packets
>
> With this commit, the guest virtio-vsock RX worker keeps the connected
> lookup reference and lock_sock() on an established STREAM socket across a
> run of up to 64 RW packets for the same flow. The batch ends on a flow
> change, non-RW traffic, a socket state change, or the 64-packet cap. A
> connected lookup miss falls back to virtio_transport_recv_pkt().
>
> > diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_tr=
ansport.c
> > index 4f9aa9c4c3aa5..a21579c4d2650 100644
> > --- a/net/vmw_vsock/virtio_transport.c
> > +++ b/net/vmw_vsock/virtio_transport.c
> > @@ -22,6 +22,12 @@
> >  #include <linux/mutex.h>
> >  #include <net/af_vsock.h>
> >
> > +/*
> > + * Bound the number of packets processed while an RX worker owns a soc=
ket
> > + * lock. The 64-packet policy uses VHOST_NET_BATCH as a reference.
> > + */
> > +#define VIRTIO_VSOCK_RX_BATCH_MAX    64
>
> [Severity: Medium]
>
> How does this interact with the af_vsock paths that take lock_sock(sk) on
> the same socket?
>

Those paths use the same socket lock, so they can wait longer while
the RX worker processes a batch. That's the trade-off for fewer
lookups and lock/unlock calls.

The ping-pong results in the cover letter show no noticeable mean
RTT regression at 64B, 256B and 4K. These tests cover request/response
latency; they don't measure waiter latency under sustained RX load.

> Before this patch, virtio_transport_recv_pkt() took and dropped the socke=
t
> lock once per packet. Now each of these can wait for a whole batch instea=
d
> of one packet:
>
> - the connectible branch of vsock_poll()
> - vsock_connectible_sendmsg()
> - __vsock_connectible_recvmsg()
> - vsock_connectible_wait_data(), when it takes the lock again after a
>   wakeup
> - shutdown, setsockopt, getname and release
>
> VIRTIO_VSOCK_DEFAULT_RX_BUF_SIZE is SKB_WITH_OVERHEAD(1024 * 4), so 64
> packets is about 237 KB. VSOCK_DEFAULT_BUFFER_SIZE is 256 KB.
>
> One batch can therefore queue almost a full receive buffer, and fire its
> sk_data_ready() wakeups, while the woken reader is still blocked in
> lock_sock(). Credit updates driven by the reader's dequeue are delayed by
> the same amount.
>
> The commit message only covers cheaper lookup and lock/unlock. Could it
> also describe this trade-off? Latency, request/response, bidirectional or
> poll()-based results would help, since the vsock_perf poll()+read()
> receiver was replaced with a custom blocking recv() receiver.
>
> The commit message also has this table:
>
>     Fixed-syscall stress test
>     (receiver recv() size =3D sender write size; Gbit/s):
>
> At 64K it shows:
>
>            recv() calls (baseline/series): 50990/33103
>
> 2G/64K is 32768, so the series reader gets almost full-size reads. The
> recv() count is not fixed for payloads of 4K and above.
>
> Could part of the reported gain come from the reader being held off longe=
r
> and reading larger chunks, rather than only from cheaper lookup and
> locking?
>

At 4K-64K, larger reads and fewer recv() calls can contribute to the
end-to-end gain. At 64B-1K, however, both baseline and series make
1,048,577 recv() calls in the AB/BA benchmark while throughput still
increases by 91%-129%. A full batch of 64 same-flow packets needs one
connected lookup and one lock_sock()/release_sock() pair instead of 64,
so the gain is not just from fewer recv() calls.

> [ ... ]
>
> > @@ -685,11 +694,45 @@ static void virtio_transport_rx_work(struct work_=
struct *work)
>
> [ ... ]
>
> > +                     prev_batch_sk =3D batch_sk;
> > +                     if (!virtio_transport_recv_pkt_batch(&virtio_tran=
sport,
> > +                                                          skb, NULL,
> > +                                                          &batch_sk)) =
{
> > +                             batch_pkts =3D 0;
> > +                             continue;
> > +                     }
> > +
> > +                     if (batch_sk !=3D prev_batch_sk)
> > +                             batch_pkts =3D 0;
> > +
> > +                     if (++batch_pkts >=3D VIRTIO_VSOCK_RX_BATCH_MAX) =
{
> > +                             release_sock(batch_sk);
> > +                             sock_put(batch_sk);
> > +                             batch_sk =3D NULL;
> > +                             batch_pkts =3D 0;
> > +                     }
>
> [Severity: Medium]
>
> Does this cap actually let a waiting task take the socket lock?
>

The 64-packet cap bounds each uninterrupted lock hold, but it does not
guarantee handoff to a waiter; lock_sock() provides no such guarantee in
the per-packet path either. Keeping the socket locked across a batch
avoids repeated lookups and lock/unlock calls, at the cost of fewer
opportunities for other socket users to acquire the lock. Each RX worker
invocation is still bounded by the posted RX buffers, since refill only
happens at out:.

> After release_sock() here, the next loop iteration runs only these steps
> before virtio_transport_recv_pkt_batch() calls lock_sock(sk) on the same
> socket again:
>
> - virtqueue_get_buf()
> - the length checks
> - virtio_transport_deliver_tap_pkt()
> - vsock_find_connected_socket_net()
>
> lock_sock() does not hand ownership to a waiter. A task woken by
> release_sock() still has to be scheduled and recheck ownership:
>
> net/core/sock.c:__lock_sock() {
>         for (;;) {
>                 prepare_to_wait_exclusive(&sk->sk_lock.wq, &wait,
>                                         TASK_UNINTERRUPTIBLE);
>                 spin_unlock_bh(&sk->sk_lock.slock);
>                 schedule();
>                 spin_lock_bh(&sk->sk_lock.slock);
>                 if (!sock_owned_by_user(sk))
>                         break;
>         }
>         ...
> }
>
> If the RX worker already owns the lock again, the waiter goes back to
> sleep. The gap lasts about one packet's processing time, which is often
> shorter than a cross-vCPU wakeup. The loop has no cond_resched() and no
> waitqueue_active(&sk->sk_lock.wq) check.
>
> Before this patch, a waiter got this window after every packet.
>
> Can a blocked recvmsg(), close()/shutdown(), setsockopt(), or vsock
> delayed work such as close_work or connect_work now be kept out until
> rx_work finishes? That happens when the virtqueue is empty, the flow
> changes, or a non-RW packet arrives.
>
> The wait is bounded by the RX buffers posted at entry, because refill onl=
y
> happens at the out label. Even so, it can be much longer than the
> 64-packet ownership interval the commit message describes.
>
> [ ... ]
>
> > diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/vi=
rtio_transport_common.c
> > index bebf63115b263..8764405c07c4b 100644
> > --- a/net/vmw_vsock/virtio_transport_common.c
> > +++ b/net/vmw_vsock/virtio_transport_common.c
>
> [ ... ]
>
> > @@ -1912,6 +1923,72 @@ void virtio_transport_recv_pkt(struct virtio_tra=
nsport *t,
>
> [ ... ]
>
> > +     if (!sk) {
> > +             sk =3D vsock_find_connected_socket_net(&src, &dst, net);
> > +             if (!sk)
> > +                     goto recv_pkt;
> > +
> > +             if (sk->sk_type !=3D SOCK_STREAM) {
> > +                     sock_put(sk);
> > +                     goto recv_pkt;
> > +             }
>
> [ ... ]
>
> > +recv_pkt:
> > +     virtio_transport_recv_pkt(t, skb, net);
> > +     return false;
> > +}
>
> [Severity: Low]
>
> When the connected lookup misses, or finds a socket that is not
> SOCK_STREAM, does this run the same lookup twice?
>
> virtio_transport_recv_pkt_batch()
>   vsock_find_connected_socket_net()      <- takes vsock_table_lock, misse=
s
>   virtio_transport_recv_pkt()
>     virtio_transport_find_socket()
>       vsock_find_connected_socket_net()  <- same src/dst again
>       vsock_find_bound_socket_net()
>
> So every RW/STREAM packet without a connected match takes vsock_table_loc=
k
> twice. Examples are packets for a flow that was just closed, which get an
> RST reply, and type mismatches.
>
> The commit message says a miss "falls back to the existing receive path"
> but does not mention the repeated lookup. Could the fallback skip the
> connected lookup that was already done, or could the commit message note
> it?
>

The fallback repeats the connected lookup on a miss or a
socket-type mismatch. Packets matching an active batch reuse the
socket without another table lookup.

I'd keep the existing receive path as the fallback rather than add
a parameter to virtio_transport_recv_pkt() just to skip this lookup.

> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261211025655.17892-1-physicalmtea%40gmail.com
