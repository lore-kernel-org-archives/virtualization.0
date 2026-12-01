Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144748;
	b=I1KN7kMkeS6CZgduIA8ikK6EbOEc+USnBGRbIFrrjy4kMbBEE22LuagJv2z1jz/yaH2d
	 dZpDAQfNwWY0WTm92umg1SXrA0MwQGMIHiI/PWFbZqwNsEgJ0GQ8/F50VimBgXLE/jMfn
	 t2ZHkxJPwND1IOAiKj6EDLvN/N01W5MA2G9LaMBsCy8cJT2hlOb4gltkfeFzEkixvy7mi
	 U/wQ0DiHzVT2bwcfJ87il+RGrRwL2X+0ofldrgxt+WSBVTSdpZJKNGCE8GRqjCtPkSYRH
	 q+RbHYRSdKsNnSpGFY/EOgzKwe9WdvsE9bB+zH9Amsdx31lF4M5Vi554My4wGsTjyOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144748;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=/otpIKt35QpI8GfS7gZf83vw+yjpEwUtkRgxP3EmZPQ=;
	b=HE5rAG3AQAq6FLf7UxwpWcQ3irfsxtj2NU66ZHl9CemR017aha/T391IB2ZKiR8eXjAh
	 +Ov0O//mEqEuevW0dTaKNHmw6I4lXxu1SnUiqjgswgPj6359yBDh9zdzoOdDlWZVC/DvB
	 LPyNKa6qZiPpNt5hN+jG5NwmlePUG/RUnDD4CDobw4bu17w8uexSBJQw9Kr9sITW1trmB
	 vTHBpVO6tZhjpaNm4gJl87+jI+l+2W/MgfcKS7e1ySgSnx+8QWQyJODtHZB1t50Mmfei3
	 OW42MkL1ESG98aLPAMQIExltGWo28YXrc0RC9nyb8Gh3YjqATZwykw/njPlwNF7vf6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YdV2Vyc3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DBA606A330
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 17:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DBA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YdV2Vyc3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796144747;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/otpIKt35QpI8GfS7gZf83vw+yjpEwUtkRgxP3EmZPQ=;
	b=YdV2Vyc35hVol0GNBP5k8H8PyS/dj0J9i5+I6IfNRG3yoqd4Pmq5Pc1ZCDRwwGJu1D4hFS
	N3zdnZ/msfDyQIchtNeiCegwvrDtFhZAC1sd4aRPyfDdg2iL3FBqLPXE7+3HjpUoDroCA0
	ovDq9iUMZbUnDUU5fECS28nxef98Q48=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-635-fkgIj-gPMvCbNEm4-QIRYw-1; Tue, 1 Dec 2026 17:05:43 +0000
X-MC-Unique: fkgIj-gPMvCbNEm4-QIRYw-1
X-Mimecast-MFC-AGG-ID: fkgIj-gPMvCbNEm4-QIRYw_1796144742
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bba856092dso46413175e9.1
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 09:05:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144742; x=1796749542;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/otpIKt35QpI8GfS7gZf83vw+yjpEwUtkRgxP3EmZPQ=;
        b=NZOmDmbcj0cMzzB/zeJ46+G5Rm+5ncXhp6Qr4+fxfRioPNwKFxiwHMNEkzS/DWpEC/
         VQSWjo8UVFoyy1qAtUHkAAnDCorqN4mFWdLwetsERrfhM8GdxBDas540M85gHH0dgy2L
         1qWssU8Z6s9WfbfmST7BpCK02FQmW6yLNdri14yuo1NTGofp0JnKs1G72UUDBfagDxl8
         P/JuGak7V0PVtgKpqZzlEvjYCy3MopZ7VMtrQ4N+onKrNEbWIjHOYjBq1ax+MHMn2+Mx
         DcfYsViKFgdI0W1iE+Qz0FCMz6gU8gZmLr7mKmat79/rUkLmWi+/XsykN2qiNomkeyWy
         rokw==
X-Forwarded-Encrypted: i=1; AL+hErG14YWsszFyMRbcO8vLWzyYV8BPGjkb16hmPMbmQ3iwwdpdIs4WSG7H9agZ/ZRRomaCB3IGXsgk9W3DU9YGHw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/KpGDrCv6bGcspKEokbI61eTB910RFu0bdUm7HddD/fpWXoAG2
	er6Ml7ALDMvovh6nUflj+oSQfftVFX+D0vipMlg1N8Rc5Rg1aUZJzqtWwqXoOpl3KacyBp1X9hx
	UTQLhyAb4i+kjqF5PcOEKAsbEkkJO04U88ZN8qQ2TfSqhf/QLsM72KwzI8+D4vUaaj/m+
X-Gm-Gg: AZFdTZdZ2/kX1qIVeNUSyb+JX7rVSgcGF32gcWiktw+PySNwjldLbubj5p2nep+r57i
	BbvWQBAYWoN+VwU2ro5XDOZaXhUGtL5WlZ9qZFlFLda3MQUAeR7vbk0qD03vSN5inP+01tQ56tg
	CW0MnQPAekx0XeQmtGr+hl3vJfcV3GYRgpyg53KvbV86KZNNb+u6vqBViSA8rK/pyTQoOoSNj4Z
	RO9PToxiO4sfDaDG3DDpqDAlPk+BP11jmkAMzT21ZPjaFzxKDQQgvSp15aNXSgZBR3LmX9gECla
	NegaVH1oTprwowFx71wV+JawZ9xCokxMyTWLOG187ijA48BuPvN8oEFSymLnry/JiR9LKvjzLa0
	mfWD3fnGEJjDsmibuTboMyVOeapgzEWbF8gl399PDDyp4h5wrWqdDAJAb3nhh/VHk/oNSWrNyhu
	ZTgxid9ICd++mV6g==
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr739744635e9.3.1796144742357;
        Tue, 01 Dec 2026 09:05:42 -0800 (PST)
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr739743885e9.3.1796144741883;
        Tue, 01 Dec 2026 09:05:41 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm1074056465e9.3.2026.12.01.09.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:05:41 -0800 (PST)
Date: Tue, 1 Dec 2026 18:05:30 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Hu Xinyao <huxinyao@kylinsec.com.cn>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio Perez <eperezma@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race
 with peer close
Message-ID: <aw7-Nh5fEE51GYNy@sgarzare-redhat>
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: dOxvEi6tcWTk2OpzJCv7FBs0aiO1LSaHcHl3rOGbUSA_1796144742
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Mon, Nov 30, 2026 at 01:59:42PM +0900, Hu Xinyao wrote:
>virtio_transport_close() takes a socket reference and schedules
>vsk->close_work with vsk->close_work_scheduled set.
>
>Once a worker dequeues close_work, WORK_STRUCT_PENDING_BIT is cleared
>before virtio_transport_close_timeout() acquires lock_sock(sk). If a
>peer RST or SHUTDOWN arrives while close_timeout is waiting for the
>socket lock, virtio_transport_do_close(vsk, true) sets SOCK_DONE and
>calls virtio_transport_cancel_close_work(vsk, true), where
>cancel_delayed_work() returns false and skips releasing the close_work
>socket reference and removing the socket.
>
>When virtio_transport_close_timeout() then acquires lock_sock(sk), it
>sees SOCK_DONE already set, skips virtio_transport_do_close(vsk, false),
>and clears vsk->close_work_scheduled, permanently leaking the socket
>reference (and on OP_RST, leaving the socket in the connected table).
>
>Call virtio_transport_cancel_close_work(vsk, false) when SOCK_DONE is
>already set so whichever side runs last completes the cleanup.
>
>Found during a GLM-5.4-assisted code audit and verified manually against
>mainline; compile-tested only (not triggered at runtime).
>
>Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
>Cc: stable@vger.kernel.org
>Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
>---
> net/vmw_vsock/virtio_transport_common.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>
>diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
>index 1e762a4..9dade6e 100644
>--- a/net/vmw_vsock/virtio_transport_common.c
>+++ b/net/vmw_vsock/virtio_transport_common.c
>@@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
> 		(void)virtio_transport_reset(vsk, NULL);
>
> 		virtio_transport_do_close(vsk, false);
>+	} else {
>+		virtio_transport_cancel_close_work(vsk, false);
> 	}
>
>-	vsk->close_work_scheduled = false;

Why we are removing this?

Thanks,
Stefano

>-
> 	release_sock(sk);
> 	sock_put(sk);
> }
>-- 
>2.43.0
>
