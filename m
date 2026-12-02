Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202947;
	b=N8HOjQPqVwUOMIrmbvpk9S3dPjae2Bt9i/934MtCymIKtTySVYxVplNuet3zbTas1FwI
	 vCZJ2N1MswTrLcAmlxZsGqS9xxuhunyTzWty7bdUUr0fWYN3x3Xkl6basyg45C0Ux6ZEm
	 9y8JKF2DzveyoNIuBzWfqd6GQ35DRH1EVDrA3SSMmM9qZEk218HT/PCJmzmjQZAVUvQq4
	 R6hSy72cV37tbNlC142SmxpMJTvkBlMO3sRlTi73IuZgNNAsGG4yjrb3vUlcRUi/YDAfL
	 1CSGc8MReYbWA3lt144QHSLAqeMbbS5iKKsxQyoZGHInOx8c8R2XGlZHpHjQyWkTsyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202947;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
	b=mFyJ2CDWZjKAHeU0H6O/GZkmyLeRplMzwn4GlzFNuGLpgU+IWay/LUuRJ2rvB2iP671m
	 gzSdCUpU1k2Ua/pTKqe0Z1Pe74kmYZHSNJzloomgJSABQLAfyAQrccAIxCZQOXxMvglLz
	 MCTbzYCQ0Euh8Uiu288VxYlXZR4Yhurd6ZbY1Por+2mqQHMpWx5waXU0ACkbX5ecKHFZR
	 K4Z5RM2S8NfRQseeYKxUqZhnkbGsViHBBjZmQ5s/+CjzKj9HuzAX1nR18X1yeTDLnqNYL
	 9zM5aL+tOXMDAn5EZeC9KpobisKWJaOwRYLrD7xdovzCiWwnNPmndBWgSR6bNpPDqNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cng8gwHp;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C3760A2606
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 09:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7C3760A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cng8gwHp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796202945;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
	b=cng8gwHpjZDvVtVnmrgq0DLkllFKUGCDQq5oVVphe1pjSUsNBL/ofkmoHtODT+jHwcPlIs
	3u8kKgQcoWXMTTWn3DpFFMLwxgOvWUvlzkP+gBvasIRfTnpc6one/N5dtgzRfIKcdDavXU
	rp05Az+bKUgBzKliv1db5gGVylhpc34=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-618-0cn4TarsNSGXbjp4Z3AFyw-1; Wed, 2 Dec 2026 09:15:42 +0000
X-MC-Unique: 0cn4TarsNSGXbjp4Z3AFyw-1
X-Mimecast-MFC-AGG-ID: 0cn4TarsNSGXbjp4Z3AFyw_1796202941
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso64115185e9.3
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 01:15:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202941; x=1796807741;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
        b=HIvVLnIcnmioRQKHOn1IcwfjgpSzUASEZNbxF4B8rokDiimatDvV98a+ynu38AQjte
         3oC9pY2aqe7XgvPdUie4BMxrsv2u4jBm9OYNhVWsjcEeQzANYpJbFfNNlH6e30vUtgY5
         HM8J2KWXoRVi8DSms91g0HnAIqApCmaCxkWUmmdHlkC6PdQZVdY0EyZXHysvasYgIq3M
         3cPGLzJJPyWCWEbVaJpc8Tfv5ADPzgJhh9YtFCvybSMSk2N5YfvafKayyKQGoLuFuHwu
         ggTJ9hsi9oWgup8zmpXycsH90IMeuN32rS45r7K1tx1fQD9kXFb7ctMMAQkhCKJEDsi7
         wSdg==
X-Forwarded-Encrypted: i=1; AL+hErFbgTHAfb8CFMHTZ5aZoVYRFx7egzqLE1lKKFhzLOxr8hbGSCmpDylk5Z7V6UCHFFPlYmPUrtvBdg0hJEaFFg==@lists.linux.dev
X-Gm-Message-State: APuU4Z//yd5mDaF4C9o5Nt1yqlV1tn39UTfnaE/aibS0gjWktIhM8HwH
	qM9d7x23WgOAdOps2HX0iLdYst27igrxPvub8eykwcnq3nXf4d4IbVsiPpveszdW9xPzFU5uy2e
	beeoQ4gBd1A04y94K7vjGLJ/E1GRT9+dLPF1jCAcxL812gkGsnKxQ4ytwqnOiZYx1iZm8
X-Gm-Gg: AZFdTZeNr0SHsLYkgQoO3GZ+6aSMuZptZcoaMNH+h6Tg9zSfTEfLtMNgrPWf1BcOE2j
	UJKHtjhXB+pdwwTnCmt/FyTml0VpR7Z7/Ah1xViGlkJUsJdaLdRLu9Np9WOGWG2Vi1lv+9ur9+V
	/+Mhcb59sIO7qrIrxeiHDtWpIuOXBsilPOk2a3jP++X4Nnhr9b186ir/66S7K6ZIggFlBYnRHnT
	zXuFEDkWuF9G7Sl0VUb0R36Z8evSeO7oERbdamarA/6PNmqz8iRRCLV+imWtJrY/B4yes9TIcm3
	mOqIUv1Z2JmhQG+6Z6z+wtWkxCcbZCCuXoYUXk8oy4u15kLL/fj4SpaFR5DeT2DTYnlkAz1fjlL
	G4Ke1XRV+cd5JsmeyEd1bx/5pmaKzxg0aGM3nhG6dulfa/grHog6vtGPCSX9sExmKif781EkaZw
	mz4jDdEBgNayqPzQ==
X-Received: by 2002:a05:600c:674f:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bb88814c37mr750115935e9.20.1796202940667;
        Wed, 02 Dec 2026 01:15:40 -0800 (PST)
X-Received: by 2002:a05:600c:674f:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bb88814c37mr750115355e9.20.1796202940105;
        Wed, 02 Dec 2026 01:15:40 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1072833965e9.10.2026.12.02.01.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:15:39 -0800 (PST)
Date: Wed, 2 Dec 2026 10:15:32 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: jrmmhm.kernel@eldare.de
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Michal Luczaj <mhal@rbox.co>, linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data
 to read
Message-ID: <aw_g9_8PNUl6BI8o@sgarzare-redhat>
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Kz-7bKd7Ki_Lw4hoqu9BPfDVhQ6zKoCdnCaLD_a3I_I_1796202941
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Tue, Dec 01, 2026 at 09:32:33AM +0100, Jerome Mohm via B4 Relay wrote:
>From: Jerome Mohm <jrmmhm.kernel@eldare.de>
>
>A blocking recv() on a vsock socket in a sockmap can keep sleeping
>after its data has become readable, until its timeout or a signal.
>
>vsock_sk_has_data() counts skbs in psock->ingress_skb, which recvmsg
>cannot read. With skbs only there, vsock_bpf_recvmsg() falls back to
>__vsock_recvmsg(), which waits for transport data and never looks at
>ingress_msg, where a verdict program puts the data. This happens when
>the socket is the target of an egress redirect and its peer does not
>read: the socket's own data queues behind the redirected skbs.
>
>Do not count ingress_skb (tcp_bpf does not either), so the reader
>stays in vsock_msg_wait_data() until the backlog has moved the data to
>ingress_msg. Before the prerequisite named in the stable tag that wait
>held the socket lock, so this must not be backported without it.
>
>One behaviour change, read in the code and not run: a stream read of
>at least the buffer size with MSG_WAITALL (or with SO_RCVLOWAT that
>high) got -ENOMEM at once while skbs sat only in ingress_skb. It now
>waits for data, as it already does when ingress_skb is empty.
>
>Found by the netdev Sashiko review of an earlier patch to this file.
>A way to trigger it, an egress redirect to a socket whose peer does

IMO this can go after ---

Anyway, if you are happy with that and net maintainers like it, I'm fine.

The patch LGTM:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

>not read, was found with the help of Anthropic's Claude. Reproduced on
>an unmodified kernel in a VM over vsock loopback, with stream and
>seqpacket sockets: the reader got -EAGAIN when its SO_RCVTIMEO ran out
>with its data queued. With the fix it gets the data. The vsock
>vmtest.sh single-VM tests and the BPF sockmap_basic, sockmap_listen
>and sockmap_redir tests pass but do not reach this case. I did not run
>this case over the virtio transport and did not test a tree without
>that prerequisite.
>
>Fixes: 634f1a7110b4 ("vsock: support sockmap")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Closes: https://lore.kernel.org/netdev/179123556339.434549.8635789838298158117@kernel.org/
>Cc: stable@vger.kernel.org # cfd56c8720f8: vsock/bpf: release sock lock while waiting for data in recvmsg
>Signed-off-by: Jerome Mohm <jrmmhm.kernel@eldare.de>
>---
>The review named an ingress redirect as the way into ingress_skb. For
>vsock that returns SK_DROP since commit 9c5bd93edf7b ("bpf, sockmap:
>SK_DROP on attempted redirects of unsupported af_vsock"); hence the
>egress redirect above.
>
>Also run: with skbs in ingress_skb the read still ends on timeout,
>signal, shutdown and socket error. The test programs are available
>on request.
>---
> net/vmw_vsock/vsock_bpf.c | 1 -
> 1 file changed, 1 deletion(-)
>
>diff --git a/net/vmw_vsock/vsock_bpf.c b/net/vmw_vsock/vsock_bpf.c
>index 41307759da99..c1bc4ed04680 100644
>--- a/net/vmw_vsock/vsock_bpf.c
>+++ b/net/vmw_vsock/vsock_bpf.c
>@@ -14,7 +14,6 @@
>
> #define vsock_sk_has_data(__sk, __psock)				\
> 		({	!skb_queue_empty(&(__sk)->sk_receive_queue) ||	\
>-			!skb_queue_empty(&(__psock)->ingress_skb) ||	\
> 			!list_empty(&(__psock)->ingress_msg);		\
> 		})
>
>
>---
>base-commit: 656683f2e292a8ab28b1863a9a8aa0f9417b58a5
>change-id: 20261201-kup7-ingress-skb-send-2a76d115d76b
>
>Best regards,
>--
>Jerome Mohm <jrmmhm.kernel@eldare.de>
>
>
