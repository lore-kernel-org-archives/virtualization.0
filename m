Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698717;
	b=OjIePtpwCZXpYvjw5500i6KO6csPw6BtTca9iJ33HHscYALGaGE1GgcGIv1SVlHjUgjv
	 zMFTo6dYsrcqD7pW3oPGl4/FatCAg1IWuni4efiB6dPwj5EF8yBsxGX3Nm93exu7gPB9X
	 hCXKZh6PTCQ4bPU77bsddkvX8OIC7Vu8mDvXmd1OHLx1R/ubo3AdNxwuwtVvzDrz4w53r
	 S2XtwwiOPZjxuio5muSCv9zVoRh5pjbFxcJhtFUPYnuaaFT30Ls7Iav7IpEHQjb3aJBRv
	 nhaIwPUQuBkDLVIb1Hmb4jHbgAWKnyAnB3iTkX4FZH2TOr0XfaoPwYfxB+P6TRPfABw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gF/hY7LAtvRoLo7ak2xPUw+wiqkireOIpBUFsAP6Y0I=;
	b=DcrHWoHQuGw6dyaUBWBRPA5rNdyrmY/ovNXzCgJBSRjhu0KbJM2TkwuLB597Gt/XTD/I
	 zCeWf62sGB8Ko1eTs+/AtQrELINW5v5QnINV3ShrAWSqHq+Ywh4Yi7WWLKj5ILgh+QAZC
	 P/FrzJdDk4pL7APorJW6ERiUCQtImAqj+ufih89K0vpRuCTd2AhriwNr8/OIahtlouk5Q
	 1GKz4U5rts5OczfgEV4vU8cS6MJQjewS+ILqOpXVnrchAVkvNruItdMoDJ7oT5pvjEp53
	 JaVvaBHpIc8COU2l6uhS7v5YubsCUobAsXdqZKstL2ZNj4o2AdUdFOR3sNHnpKBvdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kHWmcyM9;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C997E606A338
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 02:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C997E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kHWmcyM9
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso47473221cf.2
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 18:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796698716; x=1797303516; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gF/hY7LAtvRoLo7ak2xPUw+wiqkireOIpBUFsAP6Y0I=;
        b=kHWmcyM9mEiGWk9gCnZyTHzicBcHozM7+ISPg9NrHoQbhAsslCkA+F2x/lJBfr8G/Q
         lxILsEqowKy5xhDzhyxBPPHo1W902f78k+2AU35uOwiZ3TIYIo+xmP3591ZaoeiQbyNC
         an249udl16z60asqx7FwITrgZRZfWlFPyq/N626o1Ox7RPkk4H0i7DxLGKwGzVZE2Pqb
         6jMryf3Dp6f/auUsYePdKq2GKhQsPSdqcl+mv9P4wnEdEfSuL+7i2vd/zRXrGM9cOFvu
         EGkJC5Gdy9NFkfialkB79G1I24T+SWjb+RyiOxhDJ4j3zJGcGLr+EB7LR3Hgfj3MQNnu
         iOZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698716; x=1797303516;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gF/hY7LAtvRoLo7ak2xPUw+wiqkireOIpBUFsAP6Y0I=;
        b=wqQmBUpFEJjrrnG/WRGYDLw4GFUN+OgrdUFaM8dyydUsqlkigFWGQfRueuTD1wg1FE
         jYI+Fp/bN/3GbXSRp66Jx2WRRHm+gGBf1rF67YFUPtFyEx4KkRpMhxzwHIzTj4WxxAok
         NrJQK8LDGmy2kb65ln3225TTTtJS2R5k67jzFqQjd1pbQp9rwIJJdCPVb5YNHekAkp3i
         /bTGegy24wglnsf4V7pchqVjCT8FvLRu6gR74s5v5Pc/F52lX9T+7/618alOACL9UjdS
         DGTmJW0OrKNJnX3v/vRCihy/pv7JhcMIJlVtegLLo/jYS+JjnFeQttuON6zcU+HG1b0X
         QaSA==
X-Forwarded-Encrypted: i=1; AL+hErFPpeIDOfCeVOLyjoqW8NxAadonm2b7CC317ISxXpCjCD+88ygYJyf2uNML43pq9mUnH4klOWBFEvaI7ReTmw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Y+EqxrAvRMzhcIWjfMkbWFRJjq75MqrxBzadJ7xKqnWjYh2/9
	R7oovaiCYi3eefvx6J/vSBnfQLFaTAXvILA9RtUHNiYmpiGBJq63oA623cuHPt8hRw2F86Yd1eC
	vYhS9Ht638g==
X-Received: from qtpa3.prod.google.com ([2002:ac8:7203:0:b0:55d:bbbf:a2ac])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5991:0:b0:55b:e0b6:f2ac
 with SMTP id d75a77b69052e-55e385a8eccmr214747301cf.9.1796698715476; Mon, 07
 Dec 2026 18:58:35 -0800 (PST)
Date: Mon, 07 Dec 2026 21:58:34 -0500
In-Reply-To: <aw_Th2YmVo7pmZsU@sgarzare-redhat>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
 <aw7-Nh5fEE51GYNy@sgarzare-redhat> <4F56BD84AD04C29B+1796182154.53519-reply-vsock-huxinyao@kylinsec.com.cn>
 <aw_Th2YmVo7pmZsU@sgarzare-redhat>
Message-ID: <willemb.31fca801ed778@google.com>
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race
 with peer close
From: Willem de Bruijn <willemb@google.com>
To: Stefano Garzarella <sgarzare@redhat.com>, Hu Xinyao <huxinyao@kylinsec.com.cn>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	Eugenio Perez <eperezma@redhat.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Stefano Garzarella wrote:
> On Wed, Dec 02, 2026 at 12:29:14PM +0900, Hu Xinyao wrote:
> >On Tue, Dec 01, 2026 at 06:05:30PM +0100, Stefano Garzarella wrote:
> >> >diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> >> >index 1e762a4..9dade6e 100644
> >> >--- a/net/vmw_vsock/virtio_transport_common.c
> >> >+++ b/net/vmw_vsock/virtio_transport_common.c
> >> >@@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
> >> > 		(void)virtio_transport_reset(vsk, NULL);
> >> >
> >> > 		virtio_transport_do_close(vsk, false);
> >> >+	} else {
> >> >+		virtio_transport_cancel_close_work(vsk, false);
> >> > 	}
> >> >
> >> >-	vsk->close_work_scheduled = false;
> >>
> >> Why we are removing this?
> >
> >Hi Stefano,
> >
> >With the else branch added, both branches now call
> >virtio_transport_cancel_close_work(vsk, false) (the !SOCK_DONE branch
> >via virtio_transport_do_close(vsk, false), and the SOCK_DONE branch
> >directly).
> 
> Okay, I see now.
> 
> >
> >In virtio_transport_cancel_close_work(vsk, false), !cancel_timeout is
> >unconditionally true, so whenever vsk->close_work_scheduled is set it
> >already clears vsk->close_work_scheduled = false (along with calling
> >virtio_transport_remove_sock(vsk) and sock_put(sk)), and if it was
> >already false it remains false. Previously, the trailing assignment only
> >had an effect when SOCK_DONE was already set and do_close() was skipped,
> >clearing the flag without releasing the socket reference or removing the
> >socket.
> >
> >Sorry for not spelling that out in the commit message (since
> >virtio_transport_cancel_close_work() is outside the diff context).
> >Alternatively, we could avoid the else branch and just replace
> >"vsk->close_work_scheduled = false;" with an unconditional
> >"virtio_transport_cancel_close_work(vsk, false);" after the if
> >(!sock_flag(sk, SOCK_DONE)) block, which is a no-op if do_close()
> >already ran. Happy to send a v2 whichever way you prefer.
> 
> Just mention this in the commit message. Without too many words, 
> including only the necessary information. The commit message is already 
> hard enough to understand...
> 
> This is just how I'd have wrote it (just a suggestion, feel free to 
> write as you prefer):
> 
>    virtio_transport_close() takes a socket reference and schedules
>    vsk->close_work, which runs virtio_transport_close_timeout(). If the
>    peer resets the connection after the work started running but before
>    it takes the socket lock, nobody drops that reference:
>    
>      CPU0 (close_work)                 CPU1 (rx: OP_RST)
>      close_timeout()
>                                        lock_sock()
>        lock_sock() /* waits */         do_close(vsk, true)
> 				        SOCK_DONE = 1
> 				        cancel_delayed_work() == false
> 				        /* ref not dropped */
> 				      release_sock()
>        SOCK_DONE set, skip do_close()
>        close_work_scheduled = false /* ref leaked */
>    
>    Fix it by letting virtio_transport_close_timeout() complete the cleanup
>    when SOCK_DONE is already set. The explicit "close_work_scheduled =
>    false" is no longer needed, since virtio_transport_cancel_close_work()
>    clears it in both branches.
> 

pw-bot: cr
