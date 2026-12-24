Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103755;
	b=wUdirWo2kJdpixbVmrL4SR7PqVG2YKbLM4QlZWN67i6HL+21pWvugH3OMnGUruE+egKf
	 Bo7d5yG6HwebZzTE578graafAu/WByC23KaJJHqJoCdZcjI0NVdy8O2CEEot/D4gWIDx4
	 0FG1El/TvA1U5Z5YMMaAQmsoYYnAfceGSOBbcAAiVOzx6cUOSO03ZN46ySioRfKnl502z
	 v4I/yEpUpSVMsobMEBAhZiKvOQbLF8+Qx8Boqr41Kb0ArXk1D+PoLlF6p6F8tjfLh8qlD
	 gR3hUjSiuvAdGOm70/NufvH5A1kc8571GBv+6Y/NloQVqOL1EG0R3ogPtIN7LyxsRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103755;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
	b=xluRY4aOpq7k6CohCJBx6gxrvqPE7HhtxrX9DJgSB01bNkAdC9Pzn5IlLTW94qiYFhij
	 86Bzm8CwwkzvLieD47w7/WnP2pmOtqP/vKnZPKHqNknEw7wssf209dMEJhN9ueJ/YgmtB
	 IQHcLfPbIB04apSf3qAAe94MphZ7Nr5pMPgj4NtPZ4+Vq8RM0fvS4KV2Ell3SYfGggIDy
	 86q0DPtGIOaPuKkrwDlusZSi2uQ9p39T9eivMZ1ZpHAZd8CwSVa98SQhC8MiC/aSqaK66
	 hrBvWjo82fLFPMyKsRSjiB3UkHiAVh2o17QH55QnIGchgyahADhpiJeGUBE5/HeZT/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KZ29JajT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3910B606A320
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 09:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3910B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KZ29JajT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798103754;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
	b=KZ29JajTl5CKtuTKhCbiYaTrvEZNcgYGb6ZdvdZ70PCYXcM5fxLZcA8vVVp+GvhJJYCSGZ
	hjKQBtL6lrRKA/Qk9MJOroDlVEI9ntcxq1dDBI+X+vuMamJ3QVLwuE46O2cX5LgPTeDyGw
	xb95r5w/lpjmBdcFdGwm97ZP3K0YMdo=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-520-KBT0j8EhNt-1xdLqiSa_Lg-1; Thu, 24 Dec 2026 09:15:52 +0000
X-MC-Unique: KBT0j8EhNt-1xdLqiSa_Lg-1
X-Mimecast-MFC-AGG-ID: KBT0j8EhNt-1xdLqiSa_Lg_1798103751
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4ec95d04eb6so1594821f8f.3
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 01:15:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103751; x=1798708551;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
        b=eBdyoJbOvEWHOVV+J2vGT9Bu2SVjcPsoG+jiX8dmWjJlKDf+Wijce0UHiU1VG0uFRT
         aGN7psmrjgJ7xHcPU1ln7t6+ODUqCVJhEfSx53wxDzrrUxo32al00t60Yi48VuQMtABX
         FYekC1lrPVolN0JW9rUZ43QxWyRIJ4i3NXNpsy2nYoQSukFyPY8vnnZWqYzu2uVVN6Jg
         QRzs6YW30WmLfiNZdwBe8vbFsZ7yrnlFI7goVOqyS421q7WQags36KORzW2kE0Td1uvj
         pATRu1ChzUo7vVwkAIg87gC/iWnmjDU2gRouzkkxrwCi6fKdAbSyn57S5xPE52npv5iM
         YmHw==
X-Forwarded-Encrypted: i=1; AL+hErHhXErQeOflpAq/rxMhi3/+t9EsBgCkdEuofPx9wNifyJwocdHL+ca4RjTF3Cow85RlBtjTP2T+dHcz94zrzQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGUAsqbbEnVgDgk4aNLeQKdHRYxW35X+nl7pZJ1br0jUG9CFAzW
	tZDll5BxL/gCQ5qxCyEPR2DQPjCZhiYj8LX3iGDE5xSVxjbxRQwCtsV4R2eBl/g0rgnS6xECUam
	SdvseAnBCe9tlQ+bjMeAxq8jkds14hxGslRqOn+qnir9TP3Ilv67iCS3vbIYNpq5d4bos
X-Gm-Gg: AZFdTZfp/LbTmmAgaHOD62iCsrw8nxdrge9STFp1X64PS9tDXRIY+nmYHYmFZwE9mf3
	0lyMXbzLtNxpi73yQPjQnc6RH5C7jcF9Wpw3OwMQoC/PAein8ZYSNJl174nAN111FFpaGNcNvo1
	PAGL9sFh9EhQee0k9D3jCvT20+PJFgyu0nYAu1bS0n3BQDwQtl8req6s95zz7F2JPp22TT37LAK
	K4OKp9eHMqgY9uULlxAfw7lRebA/6zaci92s3fRGQvZvPrl7fpyIXMCrsaNR6iSoRz/ps/b8u9L
	ibkgnxU01QA4McW8ulNqrMGE4F7KFuRgamTLLw3omw7POAWYDzKECPR7J5T9P77B/cE5qfLs33N
	i60peiwbAAg5DWj2IFusKUaAiWNYX+EQFAP2+CpUFeszA5KxDT+D8zg==
X-Received: by 2002:a05:6000:18a7:b0:4f1:51f8:c48e with SMTP id ffacd0b85a97d-4f151f8c75cmr1360024f8f.14.1798103750606;
        Thu, 24 Dec 2026 01:15:50 -0800 (PST)
X-Received: by 2002:a05:6000:18a7:b0:4f1:51f8:c48e with SMTP id ffacd0b85a97d-4f151f8c75cmr1359975f8f.14.1798103750050;
        Thu, 24 Dec 2026 01:15:50 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm19402038f8f.48.2026.12.24.01.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:15:49 -0800 (PST)
Date: Thu, 24 Dec 2026 04:15:46 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Xiang Mei <xmei5@asu.edu>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	co+f9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in
 virtio_net_hdr_tnl_to_skb()
Message-ID: <20261224041346-mutt-send-email-mst@kernel.org>
References: <20261223190548.3010183-1-xmei5@asu.edu>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261223190548.3010183-1-xmei5@asu.edu>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: D0mxreU-NThme2-9stL9I4FJw3Zq5q8RjDtxAYsSWQw_1798103751
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 23, 2026 at 12:05:48PM -0700, Xiang Mei wrote:
> inner_nh is never bounded against the frame directly.  It is bounded
> through inner_th, which it must not exceed, and inner_th is csum_start,
> which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
> skb_headlen().
> 
> That chain breaks because the two ends read csum_start in different byte
> orders: here with the caller's @little_endian, but the parsing below is
> called with a hard-coded little_endian = true.  On a big-endian tun
> device the two differ, nothing constrains inner_nh, and
> 
> 	iphdr = (struct iphdr *)(skb->data + inner_nh);
> 
> reads up to ~64K past skb->data.
> 
> The tunnel offsets beside csum_start in the same header are __le16, and
> the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> virtio device cannot negotiate them in the first place.  Little endian is
> the only consistent reading here.
> 
>   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
>   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
>   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
>   Call Trace:
>    dump_stack_lvl (lib/dump_stack.c:94)
>    print_report (mm/kasan/report.c:378)
>    kasan_report (mm/kasan/report.c:595)
>    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
>    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
>    tun_chr_write_iter (drivers/net/tun.c:2143)
>    vfs_write (fs/read_write.c:667)
>    ksys_write (fs/read_write.c:719)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>   The buggy address is located 7872 bytes to the right of
>    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> 
> Cc: stable@vger.kernel.org
> Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
> Reported-by: co+f9eeccae9ffdde11@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>

Right, this was in my patchset too but then I lost it.

I feel my commit log is more readable without claudisms
such as "that chain breaks", feel free to reuse
if you need to repost, but it's no biggie.


Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
>  include/linux/virtio_net.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index fc9667176f23..3135dae031a4 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h
> @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
>  	inner_l3min = virtio_l3min(inner_isv6);
>  	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
>  
> -	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
> +	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
>  	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
>  	outer_th = le16_to_cpu(vhdr->outer_th_offset);
>  	if (outer_th < outer_l3min ||
> -- 
> 2.43.0
> 
