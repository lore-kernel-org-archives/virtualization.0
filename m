Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409303;
	b=QfRdtLfxva7rE5X4YlMcXi7FkK2VYRsF5XVr6tDRCvpdXEl0MByjBembSswMU5Ponu+d
	 TwplR9D3PV0D0JDZxqlvBpdnfte2i3OVgjDsjr1isy8QqciY9mf2sx4hds0GMQ1SOoJ+l
	 HfOvuuXEgRSAQI+TnyuAmgXBQaRAJvO6JzJixn3gsp5JLHEiiiJb10Lj1ccBgcpdAAMUN
	 HGKWj1KEOlRQJGVeqLyUqrYS7ueWa2x/4tGsqiXiggG6Yqp3UGoPzo1NeldSON7idF8UX
	 MJ6Fcyn2syPxUf5fxXSOMlG3LBzH9xI9PB9CoFQKChw++7lCNDgxt/E7xDaZ7QLD9Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409303;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
	b=JBk6z9pwrZTsZLdSXEeyH0sT+ddeqX//jN2+ydnQMDQRdpf2QdUqIa1DtrE4jFGy6uWa
	 R8XHIXrVfTxEQtHbwiMm+KruuvLrBSmyDhMepUZDC4fyh7w0vIACauJZ8idpfwiOWDtgR
	 pd+S7QFYiJYSBJsIh4OILgDINJKYCLAFDcnIIFXJVpEJ6wBOXcwusT58Z25AP8nZWr2nm
	 eBSs0Dj9iS7m0FLaLlPbuxPAdgPzlZcEswMMOm9Ue/ZCH0KviZARsxp6erYVk8Gg96xFM
	 J9t+bQj/k6KYKo8ycNQjf122H5uuJuz5p0aqcsE9kQMF51Erz3lCI8Y72u+O5SgSfsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="iMrPZGF/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30F8606A32E
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 08:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30F8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iMrPZGF/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409302;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
	b=iMrPZGF/8lP3tFYWllF/JJPi+RjELooL4ssJ59IuSSfBDdX9SuHr99qHf9briKvuCSOSNa
	koUx8eWtQyjUd3uOARfX8tTljMYi9C3LDy6FiZb+XrFgQ7mbQQ26RbMv6VXFbYnRmtyGes
	npkQuyRm2UvfHXrIXGCaIRm7ZeXUwZo=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-520-o3Gvn60ZNUizLGc2Q8unCA-1; Wed, 16 Dec 2026 08:21:38 +0000
X-MC-Unique: o3Gvn60ZNUizLGc2Q8unCA-1
X-Mimecast-MFC-AGG-ID: o3Gvn60ZNUizLGc2Q8unCA_1797409297
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e0461e040so1167791f8f.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 00:21:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409297; x=1798014097;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xVcRJf+8Ua2pTqZ5wgu0ZajmYc1CPiNH+VLK0E8zoM8=;
        b=Up9rosw7SKJ5I8jqZ9HeG9abTeslTLDFmia/zkM1qeR4q+zo9ci0NEh529IRcLQhih
         3Uwz90lWu9MccxJoKw4pU49Jus0Sl140ikwJAdP8R/YCTR80WYmOo137fXmugpdsuOth
         VVrDgQborFizgZTleVD40yZd1B4cctOFG/Aia8V6fRvlPLGB6hZbwmj91dSGVyO2wICX
         w6McsXEeSKZHjVzLOTjID9b1i06clAVaCIctbmBlDnOKeEvcPnU2IKZc+FWhz6U9wSas
         IF7mLZ3FPeYWaje2ghCIRdJOUA9gMe/UMOwxfAyQb2bS172gPHxtKoWDUoTafIOeOFf3
         ub1g==
X-Forwarded-Encrypted: i=1; AL+hErF5HrqEL9gDRep3jNFoyMOr8WO9peKvqAB4K82TT98B3L7GNJNb1xszbYlDXh5cs6DGST1ZQ00+X00KI+0v9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEaXn6UmcfB6smJoeB305YsMofRj9RA22QRMlvEuVoaXqRB43Ed
	bd22d8fao6ZSCZRyzFYlHb6hKPb20GAQKBnR/mFONicxwAkxpUec75ItY1oQdaEHK+NLEGqgjq3
	Tie/WoRReyls6C2nTgsL/CH9P5Yel5ti93Ok/2gQrWaAPpCx9Wbr7H0m37H/d4BOx2Dje
X-Gm-Gg: AZFdTZe3rCA0TcBQ1P/j6kJKI3BBWtY87GM5NLFotoneVIVmChQfpDnojGfe/q6NDUn
	tTGLZ4JziKGYvdm62he8Pi9jjOO+3M+XSfoLQXTT6y5Ik5Zh5Ya94G2zawO3BRBDpd18y+hh0BN
	5cF9XwrjLhiGPSRXlTW45xkapqHqym6gCkGpb6KidQNqrkLPV7Ip3fGwHyaYBMKKiIaZj2fdX9w
	P8qzvBqD3XFgJYxfUi/6ZCn8Qh9CDV+uR3WUDYysEvYCCvmH9Pw+eIPYeRR2jD2k5P3L8dqFDYu
	Y68iTEPsissJiWMBx1ZdDk2F3/QkpRqrojIIa+MCH6lV6B7ECjR2BfLN2tOLYtqK8geTsfPzIOM
	6A3lfgld6NS6KexDiwCnDM9q5CKieWQB38zJS+6fc4o8bQqm/qh4wWJ8f/PwK8A==
X-Received: by 2002:a05:6000:1888:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4ea7fc2c5a8mr2312618f8f.43.1797409297021;
        Wed, 16 Dec 2026 00:21:37 -0800 (PST)
X-Received: by 2002:a05:6000:1888:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4ea7fc2c5a8mr2312578f8f.43.1797409296546;
        Wed, 16 Dec 2026 00:21:36 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm3899393f8f.27.2026.12.16.00.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:21:36 -0800 (PST)
Date: Wed, 16 Dec 2026 09:21:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 4/4] selftests/vsock: extend loopback tests with
 SEQPACKET
Message-ID: <ayJJpnvh_J6aNBVl@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-4-c9a98e4aeb34@rbox.co>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: P_GfseGhi9soDzBUGiHCnOwYJoCnwte740vRYpBdVbQ_1797409297
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Tue, Dec 15, 2026 at 04:58:51PM +0100, Michal Luczaj wrote:
>Test both SOCK_STREAM and _SEQPACKET.
>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> tools/testing/selftests/vsock/vmtest.sh | 7 +++++--
> 1 file changed, 5 insertions(+), 2 deletions(-)
>
>diff --git a/tools/testing/selftests/vsock/vmtest.sh b/tools/testing/selftests/vsock/vmtest.sh
>index efa36f56d8ca..761751fd8413 100755
>--- a/tools/testing/selftests/vsock/vmtest.sh
>+++ b/tools/testing/selftests/vsock/vmtest.sh
>@@ -1151,16 +1151,19 @@ __test_loopback_two_netns_sotype() {
>
> __test_loopback_two_netns() {
> 	local -r SOCK_STREAM=1
>+	local -r SOCK_SEQPACKET=5
> 	local exp_rc=$1
>-	local rc0
>+	local rc0 rc1
>
> 	init_namespaces
> 	shift
>
> 	__test_loopback_two_netns_sotype "$@" "$SOCK_STREAM"
> 	rc0=$?
>+	__test_loopback_two_netns_sotype "$@" "$SOCK_SEQPACKET"
>+	rc1=$?

 From LLM reviewing:

- M1 (vmtest.sh:1091,1112-1115): The SEQPACKET run binds port 12345 
   right after the STREAM run. Two things make that racy:
   - The old listener may still be alive. terminate_pids() only sends 
     SIGTERM and never waits. The vsock bind table doesn't separate 
     socket types (__vsock_find_bound_socket_net()), so the SEQPACKET 
     listener can fail with EADDRINUSE.
   - The wait for the listener doesn't notice. host_wait_for_listener 
     checks ss | grep ":12345 ", which also matches the dying STREAM 
     listener.
   - Effect: In the *_fails tests the STREAM listener never accepts a 
     connection, so it is always still alive when it gets SIGTERM. There 
     the race produces the "expected" rc1=1, so the SEQPACKET check can 
     pass without testing anything. In the *_ok tests the same race makes 
     results flaky.


@Bobby, @Michal Should we wait for terminations in terminate_pids() ?

That said, this should be a followup, so:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

