Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651952;
	b=U7yrbGEpwd6TqvDQteaepY4UIZk2Ehe5cnVdra0/hEQkWrjGh+eHVEM7Z+3j9MEXX2/z
	 /C286irgbLOaxsiqWixmQ5BnefqwjoW/Sag8sBmf6cGq0mb0m7vj4aZz1RxIWfBhuLQ4z
	 m0Vh3IweZzeCYZmQHFeCz4xwCghOVFEE+qmOU05ikR6toTfesgFSA5REC+jehIRKh8EVI
	 XGx7xxVxQhPzV1S/WLuT1MMEW3lXwKZAgL96984AzjW0/WcR6r6If8O+f2L0lp9qFUCg6
	 893GPP/DY45YrmTaHEbBxQvk8qUjnl21dUn5uwdp17RmxqWU8R8I9AtJnl2jufHCbMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651952;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
	b=VAxSYB2IEFYZ8GalHQLQz4A4ihn2fcn7hMoicmDUyzImncf97IBlqn4qo/oWug549Fok
	 +GgI0nYIycSUUPfmsTWtlod3qI5NwZw9GNyY3QUUbUH/9++z2k+fzFyjo3QzaK8z93Fh6
	 QTGhOUd1KNXL771GksiMhQzPW5hrm2cQDc4QnkvoaUK+hONyDFdAEBMNs5rKy3E2F3WIG
	 Mv+JOMN0mVuiT1V3+b1+cG0N94hnXXQoQfmfQ1d+2aukw/9I2e+x9zkHhFxKHyrboo9BT
	 zvEfcGhQ0wgu0eEmYJoemv/bnTz0776RaeC9Fj0dUNW5gONL1FC/pwhQYTHpLxNoADQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QGT9Uxfn;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3016606A31F
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 13:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3016606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QGT9Uxfn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796651950;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
	b=QGT9Uxfn61bA8tZLLgHQbO/lUmff5w8VPPkYXIcACWbAVIWoEf03ojV0e9N72N0LiCL/Pm
	y0+tOuGuSYXQIT5OcomFAWZh3lHLtMKxYTdNzMu+d9gCD+550Lr4GcoVCquRd1Z/UxipMk
	5v7P19ylwbuq+f6OLst5ShK5sGJPYVg=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-575-4kBDTDXLOSOt6DAyqhAEhQ-1; Mon, 7 Dec 2026 13:59:09 +0000
X-MC-Unique: 4kBDTDXLOSOt6DAyqhAEhQ-1
X-Mimecast-MFC-AGG-ID: 4kBDTDXLOSOt6DAyqhAEhQ_1796651948
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-499ca65ae87so2144202f8f.1
        for <virtualization@lists.linux.dev>; Mon, 07 Dec 2026 05:59:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651948; x=1797256748;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXfpR7ISsKELxFJmpBBRrzfGQjsTAmJSx0jOfuXNGCM=;
        b=2M/IiZIqp795DShrQRobAYbkZShJFusJm0VeL2T9VK8w6zp4wLWE6EUOu+r9F2eoK9
         oz8pUDfPrL9Ngj9siEnxC5HKwpVtH7YtVY1CAsWfdEga8W9h2manXEvubnqXJ/i6zfqt
         M9cjkWdWHV3wyWVO/XrI7BF80D7q8PpBRADQZ5sdeYx1OY/Oral9oQQzZjdft/zNp1X/
         xXZ5q2Qc+We2hABRZisQYHmAImrwqhK5q1N+g6kzDc5tvGe3uLMHwS0K2G0PXJ6h+Rmj
         ri4pKo3EtEprk/fBNVQuqX0zpfFjVSoI423T1KgJjoMwNGEeUIe1j35Njsd0dndFvIs3
         rovQ==
X-Forwarded-Encrypted: i=1; AL+hErHzvGL+Mv6QU/BrydguQI3/P1svjl5h/rgEHaoXytKD9e+hr7MiSdMoOscXdXtBC5F7lpnhqJCGCoH2Q2Tq0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEJYkNn7jnkvzTOEYLBhxAoAnlFf79o55hn9MxaqrseuNghiIH0
	0fwHdOYpehqRa7O1ex/hmUYszxpZAWth9A/LxBOq/OCHj0I5cOckziWhO330pn/4xVgQMEVd6AL
	Z6nX+gQirrdy822zQdrZ+TQcH7Q5TCI0ROTkchFDJBAt/GbDBOyjqvEqxmlZwGk5maIfP
X-Gm-Gg: AZFdTZeT75bHBDk3/j6h9BfZdWnW6mscQ3wOtwh54Zepok7AyiRrYZA+RcmpPNH5O54
	Bh8lJa/0F21CBWu5tDn8TgZR+wZQ2yJxE9l3XlGh/JfY8o0iKdtgS1ROB2A17W2lkAUlBAus6SP
	1pmSajA6XJc2gJCId8+K3Ybl3cN+4hEF80NMHVaIjVG/PCnKuvKkJIJ2VkSK5awF0YnpWGMI+ME
	m+hvOB+yCFnmAsr0l7ReGXtMyUMWUH3Kod70z4xTgL382JIBquuh1bb52xMTbquPmzr6KV+7g9O
	EV4IaEZX1PvchtGy8JN0ZsMx74QCEtxWsHDJ6EVMLDwdZzg/iF5M3utmb/xPXV+5d+LmK9+fNOi
	E7eiu3yaK+DpkDkiHSZseK/BLdqzphodmBuuZnXAt
X-Received: by 2002:a05:6000:18a6:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4d1e8dbce01mr26783505f8f.6.1796651947657;
        Mon, 07 Dec 2026 05:59:07 -0800 (PST)
X-Received: by 2002:a05:6000:18a6:b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4d1e8dbce01mr26783410f8f.6.1796651946993;
        Mon, 07 Dec 2026 05:59:06 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm17025430f8f.6.2026.12.07.05.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:59:06 -0800 (PST)
Date: Mon, 7 Dec 2026 08:59:02 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry
 cannot fix
Message-ID: <20261207085801-mutt-send-email-mst@kernel.org>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CR4QI2PAh13uuSNbE5AYLYTu3sOAUGxIydlA29xPU-c_1796651948
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Dec 06, 2026 at 05:26:34AM -0800, Haishuang Yan wrote:
> When sendmsg() or vhost_net_build_xdp() fails with an error that a retry
> cannot fix, vhost_net puts the descriptor back and the worker retries the
> same packet at once. The TX queue stops and the worker uses a full CPU.
> 
> Patch 1 drops the packet on -ENOMEM/-ENOBUFS from sendmsg() (e.g. an 8MB
> frame on tun). Patch 2 drops packets with a bad virtio-net header in the
> XDP batch path.
> 
> Trade-off of patch 1: a transient allocation failure now drops the packet
> instead of retrying. With 10% of order >= 3 allocations failing in the
> vhost worker, a guest TCP stream went from 104 to 42 Gbit/s; at 1% there
> was no throughput loss, only some retransmits. I can add a bounded retry
> instead if preferred.

So we are trading a ton of performance for ... what exactly?

You send a ton of bad packets, break your networking. Why is this an issue?


> Tested on x86_64 with a program that drives /dev/vhost-net and queues a
> bad packet followed by a good one: before, the queue is stuck; after,
> both packets complete.
> 
> The issues were found with the help of an AI coding assistant.
> 
> Haishuang Yan (2):
>   vhost_net: drop TX packets that tun cannot allocate
>   vhost_net: drop TX packets with a bad header in the XDP batch path
> 
>  drivers/vhost/net.c | 17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> 
> base-commit: ef3e21c61baa74e39a49b75318bd4541562ec43f
> -- 
> 2.43.0
> 
> 
