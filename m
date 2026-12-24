Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102155;
	b=BdPNEJMZ7F4RC42ZlRqF1WZYgKHOTGIxYIq4+alzTYbMg2J+lXYa3LMvhCb5oivE/L1y
	 T1cOz1KIoP8JyrH8cBLmvZnHLZX24ua5stI4G4x3fZVr+xaax8tp8ZwnmMabYdG51JbAy
	 clfarNkOsF8JfF/y0SsIhTEH+9xf1xiUkdBOf1kEp3dEtSLZsK0v7L5a0+xtilRXOA5c7
	 BDbj5vdZ6gxXmH5hvb7XKBokSQeM09j1BuBiKTqqIcDIsnprUXZFMWrifprFKXzm4TMJQ
	 n4H/Tq+kFanLMN1Y4hAQF7KQaOBMPvoxPfTfq7QpunHesx1DcmzlxynlqI9zFgYa17w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102155;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
	b=noTAkuFn5Gr0WOSspuXwlf+L+6M27ICvwQRu6e8QpGDzODurBmC9EVIa0xwjSyokykmn
	 MPAIYSA7ykUexPxTSSCHaMd9xx8retUxyQCJZ7Qw/5HDaE5MCrSwqzovIE921V/rBPv/Z
	 NNbY5oD4fLaEcr+lGVP3KdqRFs5ONy/0HlAHjtZMK3e9EADo3XwuaukFiUHjxQJxOjSsM
	 EINKT2SjmjByXIPqbOPEU4+iN36suueUtG4y4ZlMHtAU//tMnpaqovqkFmGZmCkQYg+t/
	 a7fzYnA6t0DknzCGkuHajZheNk8zDEsuTdhSlk9GzxjgqaL/GzVAwetfKEPO9yCDF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ezzUkkWa;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834D0606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 08:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ezzUkkWa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798102153;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
	b=ezzUkkWajwOwcV8cLsJZxL3SISuyVpJQ5VS0GhziQaZNO6BYgK+1eMYC09iD6pZOATQKd3
	ybCu7t895yLPj1FqidyZNe5ix5IHf8PV24xWQkJyW376qNPWUwH7wtMp+VDwV8TfPmmELM
	6A9OX87WbmD1uOCRz6wegD/PcahUm6Y=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-151-AHub-7yHMGewrPLMmL4GCQ-1; Thu, 24 Dec 2026 08:49:11 +0000
X-MC-Unique: AHub-7yHMGewrPLMmL4GCQ-1
X-Mimecast-MFC-AGG-ID: AHub-7yHMGewrPLMmL4GCQ_1798102150
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4efaef411ebso1592971f8f.1
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 00:49:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102150; x=1798706950;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
        b=is+kve0SblzvxIeYW2xE839luMJEMXFA5RsL1Tt2P7LZdXaUBYzsFwuGtDM5wr5p+S
         7Yf2U83ghnaNkrhRymm8PBEtuVUUD/EzC5OgH1TpeyprfRs4YNAphWB+lsP5SIjHiCCZ
         30XMYmEtSY9qiknumoYl/49cP8ehckx5e8v4lvDB5R4Ak48R+0j2wAFIwAFO5qPfl050
         f3ZIxTEVk33VwibwWALZBhM0uM7u+IILSDzlUeK0Y5nK8KLi6UNRvCb9Lge1CQHCE22G
         OwCcZHhee9dvzq37ixxY39qMT2ENXiU2yDqCjuL/CM+KYOfXJwoeYnHOlJuApVwqAzep
         uDKg==
X-Forwarded-Encrypted: i=1; AL+hErEu0bfjQtfK67hHHbo+Nk0UrK+c1z+uBMf6PUaiDkzrAiR2WvAmDFqgR8OfBAWdOweFtzP6OaRBrE5RwxPXeA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE2nL5b3hMFS9Xo7g81N0LVR0P1cOPspgQZainlHrvYujadp1MA
	DN4p4YGwf6Un1xYC7Icez11ri1frMIIPRZLrE5ECwRquCScW8LwI/HqOqafcDO6TnKH3RZNB1sc
	28PbuK6gWjvMd8oX8D/V3E/ruEnj+dqGiKo8QZtvAlm3Se0T7gNUWnbNDT0OzkCZkQ18g
X-Gm-Gg: AZFdTZeHtx2YJA9iDLUJIUOw+dcbG4U5CZ6xo9+l5R4RvwhcQ6rGK5c7MTvp96bXUmM
	drAZ0PDW9tMOL5QRZXGZiEjtyivP/mZ+xiWXZjsueOSmvD0KhF1CEUWRCebZfkpGQ2kfQyW8utO
	uhes2iefJbZZegb0F5L+dcmjixcvayXmXMlK9SjjSXDPHkXPUoIV5waTd5/1Z0Rdm2cHdEr32S6
	eIpwT72p6wlBRVlOLu3Qom5eDg9e399zn/WdC7nPcXJSlTM2QiqU/oxUO++xQyaloLze0v0HkcD
	FPDjnjL8ZjE6f5XKGI8pGlOdDt75VIgdkm+jnUaO2fG4iIfxAUhJJ+QGzlSqO0ujl1uz+atvmtC
	180el8KI8JeW0+OUp7Bp3QNGud+YdwzGv6jadqCbxRDCyJE3E3Z49MA==
X-Received: by 2002:adf:e012:0:10b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4effb7a703emr10152788f8f.2.1798102150173;
        Thu, 24 Dec 2026 00:49:10 -0800 (PST)
X-Received: by 2002:adf:e012:0:10b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4effb7a703emr10152760f8f.2.1798102149623;
        Thu, 24 Dec 2026 00:49:09 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm9937266f8f.35.2026.12.24.00.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:49:09 -0800 (PST)
Date: Thu, 24 Dec 2026 03:49:06 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: xmei5@asu.edu, jasowangio@gmail.com, eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	co%2Bf9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in
 virtio_net_hdr_tnl_to_skb()
Message-ID: <20261224034811-mutt-send-email-mst@kernel.org>
References: <20261223190548.3010183-1-xmei5@asu.edu>
 <OS3PR01MB1025154CE6F384FC861BF6C30E726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <OS3PR01MB1025154CE6F384FC861BF6C30E726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9Z4RoTj0KkfRPYMaUyCs-Zo_wEg-mwUvXRIbqujarSY_1798102150
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 24, 2026 at 07:05:49AM +0000, Jiaming Fan wrote:
> dup MST's patch:
> 
> https://lore.kernel.org/all/dfcede18b8d54519bf586b8e5099e89ec63bf014%2E1792668082%2Egit%2Emst%40redhat%2Ecom/


Hmm good point. Patches 4 / 5 in that series got stuck but I think I should
just repost this one separately.



> > inner_nh is never bounded against the frame directly.  It is bounded
> > through inner_th, which it must not exceed, and inner_th is csum_start,
> > which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
> > skb_headlen().
> >
> > That chain breaks because the two ends read csum_start in different byte
> > orders: here with the caller's @little_endian, but the parsing below is
> > called with a hard-coded little_endian = true.  On a big-endian tun
> > device the two differ, nothing constrains inner_nh, and
> >
> > 	iphdr = (struct iphdr *)(skb->data + inner_nh);
> >
> > reads up to ~64K past skb->data.
> >
> > The tunnel offsets beside csum_start in the same header are __le16, and
> > the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> > virtio device cannot negotiate them in the first place.  Little endian is
> > the only consistent reading here.
> >
> >   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
> >   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
> >   Call Trace:
> >    dump_stack_lvl (lib/dump_stack.c:94)
> >    print_report (mm/kasan/report.c:378)
> >    kasan_report (mm/kasan/report.c:595)
> >    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
> >    tun_chr_write_iter (drivers/net/tun.c:2143)
> >    vfs_write (fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   The buggy address is located 7872 bytes to the right of
> >    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> >
> > Cc: stable@vger.kernel.org
> > Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
> > Reported-by: co+f9eeccae9ffdde11@bugs.sh
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
> > ---
> >  include/linux/virtio_net.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> > index fc9667176f23..3135dae031a4 100644
> > --- a/include/linux/virtio_net.h
> > +++ b/include/linux/virtio_net.h
> > @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
> >  	inner_l3min = virtio_l3min(inner_isv6);
> >  	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
> > 
> > -	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
> > +	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
> >  	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
> >  	outer_th = le16_to_cpu(vhdr->outer_th_offset);
> >  	if (outer_th < outer_l3min ||
> > --
> > 2.43.0
> >
> >
