Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409357;
	b=IshwbR9SSDu7DzI8IWfJZ9ndlHQGy3Z9oP8z84/b7B6cvsS2/Wp8wcEp8nLNka4gPZzL
	 oj79sk4e2xMN6yUEnhoBbeo+c6Jm4OW5mpikSRVoSr6fmq3HtgKgxbrdtV/duFfoAAcx+
	 vTpOUGftGbF81g5UMfcZtK7KUXoEqTZFyKOcxjkXjCK0ATiyiTqFHWMo9XQxPoGsdN478
	 Ho0ifyRCIpUthNEuLp+dhajJvPUfUQepXN3gh4upEVJlqzbosck13kj7jyQ/Ynke5hhKj
	 shjDvq298ktS7MJit2H22V1pE1HaOFrksFkElOd8OFLkzWTRlflB+td6N4wuvSPmE0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409357;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
	b=zWiAG3tn3FRlVsjE1NNDaEFxmAKpR5QWbwNIJmBM9iBjD2lCA5nhmNtaqfguOIbnLMfA
	 ou5M1rNnP/R37Ydy6xxk7LMcpIpeBxxFpAA2LKfHnuSGLVP9JmnEPltpeQaHCIQn6c/sd
	 oy85pCXH5jGf/FY7zHoFtTzvjnvdqaJYuezvUkderopM8PkSo3Rul0EON4n9C6thjBkQS
	 mgIySlxtgYajNiMwbh4GKIgq5N1opJzGxtVSPBzynezk6fxtDpZAqDwhYmMOZaM9s5xGH
	 7OzfiJRjrcQxvctX1ioimU0dbObvTvxClBvp39W1qDd/WTC2by95T5UoFfPq1qJt+cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LWao3i8i;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED5E606A320
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 08:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED5E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LWao3i8i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409355;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
	b=LWao3i8i0bQmkmIS58GinpToEKKqZKtrdhRvLA2yZvb32Pk0AvTnNhKOmqNQXDe/ggyOGX
	vf4HPNDdroiQy6VHvGijTRiVeCFSefNuWnsb72Bn1zMNMnDj9L9sp6J3nq9RBaa7ztDZmZ
	Vm2SM9stmslQTPXakN3ahzbvjCs85YI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-130-rLQjKK9cMemnl7Zda9k6Lg-1; Wed, 16 Dec 2026 08:22:34 +0000
X-MC-Unique: rLQjKK9cMemnl7Zda9k6Lg-1
X-Mimecast-MFC-AGG-ID: rLQjKK9cMemnl7Zda9k6Lg_1797409353
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c42d1a8d38so1122838f8f.3
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 00:22:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409353; x=1798014153;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fB4X1MApslUjn3msPgoBJ9m3tQKNkPFyCHR00Ma87JQ=;
        b=rRkLRsLX3BrNB62qEnB58fTbTRW+zeRNdK8x7UiRkG4LMPLhPi3ZgQlmEc/J8H6wHT
         bBt+Lq3eyQmjTqN0CBmahbjr/LBIcM34GsW5joCJz2srnyb0J41EMY71kvKZ9h2H8EfV
         CpHF4smgbUPt8/jXGC56KW757qWXN0vAao/oNvTap8kDrQUgrwf7gj5e4hFkkb6Za58e
         nr1qgKbbCvXsn/E3JJPm6H1VvY7LMvwhrgFawXZBH4sFzIPKPRG+ULu1R82AXHK3TlM9
         Kc0TJlHIF5SdqCYl2g3w6l+yPr2Bx5Z8sYd3rb/d5biyUGFO5Yhk+W+KWVASx4336kqB
         MfVg==
X-Forwarded-Encrypted: i=1; AL+hErHnDfuAY60HYoP8AF+Z6P/4nY+8v/7WgIj3kcRRf0FM5p6cNcZXZyv/MNLuGq+6xvyeSC0O5kn4rZ81ZP6N3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEImS7FNxdZDflYfRkGO7c5AJpR1OTZZWLSdq2DzZp5kN3iMwHx
	Xm1Ly5fIP8f5ZwYzltM/4zc8Vx1HACMy2jf40TMaY/GHkSp7LJrKvfmGSC5S+CQAhTVhT3Hc6GX
	lIeq5iMMmwpcDOi/+XyRdzH1jrQBzN8pYZiS+AXBj4QWPjkBvoJrY7ADzQ3Ho9LlMPBZq
X-Gm-Gg: AZFdTZc5kq2OTptbR7coJS+QylGyVcUJB+9WAyMY2dByot+QQFsyjdCU5l2p5OHXCr4
	4Iym+z9ENkmV6QQ/cesGjqtNj8mJ+tGZ60mgB9HDDS11CBOHhWu8BT0O9qndqfyRSoriwIQGZMH
	n8Heqe0sEr0b7eZ7JRgTifc6V++ehEIFA/frJLMki0QJIPYcng+IdigWw4JuTxYW6bNdTUkh7Vg
	dk1Gj7HVbwsgiHG4fR6AftmV/tHk5p8djGyf0nJdY+CYx3RbgA+1oCkKIPYi2TW/PfuX+CKQas7
	xe9YHy42y/kIdULt28AUOdgwsJ2v3qvCqy3Vns8D6VyLXfjEb2u8tUS7otSCE033IZ2vZOgDwNM
	FUCo4Z6HA/ewovmZuYlYK1jAU4kwzOlH36HxqPfl24ULczx05Dr9oJt9k5YCL
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr3197364f8f.13.1797409352933;
        Wed, 16 Dec 2026 00:22:32 -0800 (PST)
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr3197321f8f.13.1797409352455;
        Wed, 16 Dec 2026 00:22:32 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm3766434f8f.48.2026.12.16.00.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:22:30 -0800 (PST)
Date: Wed, 16 Dec 2026 09:22:28 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 3/4] selftests/vsock: simplify loopback tests
Message-ID: <ayJKO-AKoXdWlqgl@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-3-c9a98e4aeb34@rbox.co>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-3-c9a98e4aeb34@rbox.co>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 614sgPY5u4WtPxJLm5EzC6IR4nstYmDx6vjcXhoCJN0_1797409353
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Tue, Dec 15, 2026 at 04:58:50PM +0100, Michal Luczaj wrote:
>Let __test_loopback_two_netns() take the expected test result so the
>passing and failing cases can share the logic. Fold in init_namespaces().
>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> tools/testing/selftests/vsock/vmtest.sh | 48 +++++++++------------------------
> 1 file changed, 13 insertions(+), 35 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

