Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351786;
	b=tOTZpfNuZvp4+YMWSZO+UKc/1qYXE+3tykRDHR7GT5mLg+tEc1jN542hcge5Vvezm6PX
	 z0+ILyIySRnB76/qqar30jnMsVzHIWzAFfByyiW1+B3OOaLQcfc6AkUdEkOC6qTtZEk2y
	 SnlUv8f+5pNpwyg0QsJpt5LA25jgXBbbL9jVXD1ucS3Bz8FYBfsc9x7/eUyC0XMOFSm1d
	 JCJCbq2sd61854uhsMmBylyhJvKNUteMuue3RU2ROzAOQx8eNLC9JykBB2ZDY28YhcLs5
	 hw9TdVEIa0tHTNFWeuvBebBrtR/hQSbYX9BPqIRQ9nWhl1s4RVdQ2YAQf2BLhiAGEtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351786;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
	b=3ZXycMGzSs3ts0p3+uLYb8eWWEBOdIHp3vWhd40clC5tro4hItwcet4+ls3Du52MgB9r
	 t9j3by/SFgFBxcbHKQ/BFqHDQYH1eGH7qLS1WY50qbZcZv8uYH8rBZumL/5NOjcC35O2R
	 UmSKSf4J5TL6jzcR9JE99JDfadUF4Mb6MzjwicnkVVQvZoc3Eu2togfEzmr852z77Om1j
	 CXrdnMtAZCJLANedw25cjDAzRT7Y6OR7CTk1zI/Vkvd5A9k0o5sd3zHSuSEmmEpNpFE38
	 Q1aLzLj+ru9F55lm7YBAFAHrWjqRKvUHnYvIIuTh+GnSN0DHuNOpJ3giU5dcfg/k5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="WE/vLqXe";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64EC606A337
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 16:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64EC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WE/vLqXe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797351784;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
	b=WE/vLqXep6/MGUcVmHJZF5z+yRsjvRafcsHv9a7OXlMbpnyLPVqR0esjHMUkKaOXpuXl01
	zsDg+1TKtvwqsGVgx8GxVI8JZVQMzdxdNQPuyneElP7xkZm4yhqQayWIwlz/lMUjzAQ6/F
	kfGJJHq+05fpLPH3BA1zGHr3wXQnvPM=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-441-nSzNyoFEPpKndU73EsuCUQ-1; Tue, 15 Dec 2026 16:23:02 +0000
X-MC-Unique: nSzNyoFEPpKndU73EsuCUQ-1
X-Mimecast-MFC-AGG-ID: nSzNyoFEPpKndU73EsuCUQ_1797351781
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso6817995e9.0
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 08:23:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351781; x=1797956581;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
        b=gKNiSJPNbDUauO23QkWfvVkWcsSIsCq7hKP60wC2ZcvscdBIEl5RTNbCZ1GIbjRBfy
         Lz2OvngkFMkwGrmbYwkPjkG+wNx/uAnW1baedpej0Wjhu0Xlr2OCPjrHKUs1Cu/1uNdg
         0RxIryCUfsar2WFofOqMffUE7SHJKNL966JdwgdlAuQlMHrQZD3MoCzZ3jiUDF79z8Aq
         dHG2NKn8G7YIPBfRD7mNdPrdppOa8SA+uolPhRPIsEegYNzFnt+fnLO3Opfy24Tmainr
         6Blt4wRYOkyMpRDwaQbthvCl6iwB8wcMxhOuwBM99foerSu2vJydJXu3hqhxOsi9zQ+O
         5v+A==
X-Forwarded-Encrypted: i=1; AL+hErFcYl8Hj5H3rMRCZv9ejRlYVz2gOlc4qqLl7L9RpuQ7DJZwjJDeTWL4rkoGekp60A6ckBhaunY+MYLa94W8Lw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGOtk5dziPas+HUTKGwd1EgpVypVSE22rdjS7Z3cPJyG83DMYwj
	1NIrAQ8f7mVxoF1Qp7/2crTZPVzwhU5ZtOWH25lzEGJkbqlOcpjUDT9Op9YroKtM1pbMHPB+PhG
	eecAsvHhSsYzx0nkIaCy+VLV+D1iKV1pr8gbc2akagvZ8iEsVy3J4ddt6JWguxTS4WZ4D
X-Gm-Gg: AZFdTZcEWLhxH+9la36K1Mjc2Q2kQoEnzvbKupZnhCrOaT2VAe1dO6M3gr5fVjvpSk6
	3NGm3YfMVXCdXobV1YDXFdJwlq1UVIApXEaNbN2g4r5X5vaIY8oDpnGiafhbn/ybcu+s3Ah9eqv
	ix+PzByIn284ZI5q0EnUeE3IFagBFZLm6oA3CDPu+r0XwpZg7AXjHyYsAo1psXxqtmjcrUOocES
	CZBSsbhOZ54y0OV75JB34bFjI2O4KmSSfHCQx1w8eCsfea48iNIyee96wbFTmgUZrrs0LbxSTZg
	pFwKJJTx7/+NGORwYbsH0HmqGedGJr5BL6KGnA3Xwr4MOZX9HvvZhtNXKv2EIbnoW1ksdN3IXXF
	bYMINrxEp5WOQIruYDNYMQYumNl5C+UDL0tscW+jbvsJoQsbR74jwETx40RzODIvC
X-Received: by 2002:a05:600c:1d06:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd8c1bec8fmr51313115e9.22.1797351781325;
        Tue, 15 Dec 2026 08:23:01 -0800 (PST)
X-Received: by 2002:a05:600c:1d06:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd8c1bec8fmr51312395e9.22.1797351780718;
        Tue, 15 Dec 2026 08:23:00 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286deeasm708915e9.3.2026.12.15.08.22.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:22:59 -0800 (PST)
Date: Tue, 15 Dec 2026 17:22:54 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
Message-ID: <ayFn7OQ7GudPFapx@sgarzare-redhat>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
 <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: epjSIDzZkF43yVV2b29QhuRBynOMSmxPmGYwFG8yzqw_1797351781
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Tue, Dec 15, 2026 at 04:59:40PM +0100, Michal Luczaj wrote:
>On 12/15/26 03:47, Bobby Eshleman wrote:
>> Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
>> vhost_vsock_reset_orphans(), which still sets sk_state to
>> SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
>>
>> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
>> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
>
>Right :)
>https://lore.kernel.org/netdev/20261112-transport-reset-state-fix-v1-1-5698375f52a9@rbox.co/

I saw this patch briefly this morning and told myself I'd take a closer 
look at the ML because I thought we'd already fixed it, and in fact...
Thanks for the link :-)

Why haven't we merged it? To send it to net-next?

>
>Note Stefano's R-b. I don't know, but maybe you can carry it here.

Feel free to carry it:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

@Michal but since you sent it first, feel free to resend to net-next if 
Bobby agrees. Or at least we should at a 

Co-developed-by: Michal Luczaj <mhal@rbox.co>

Thanks,
Stefano

>
>> Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> ---
>> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
>> ---
>Something went wrong with ---?
>
>But anyway
>Reviewed-by: Michal Luczaj <mhal@rbox.co>
>
>Thanks
>
>
