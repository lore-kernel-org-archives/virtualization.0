Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135616;
	b=shGk6q4OO2NxTUpvPRfdXqIJn0+JL77D5tvlGiWtzzLQ947yFaOKrgXrrGeOH7cw5E0u
	 5itO2IKyEhg11VydOEC9CNkvHj2KQFBUQ6ns14xyyd4jLarBOsZhhxIsGojBkQZhQR1IM
	 MVFKNvlKQRT7etb4CW2HaqVtxgQ+mQFp+PmBWiZIjg4ryzGlydOb9aNp6Vdby/12swdZl
	 4v3okwNfq5AbLP0Hso+qcBRy6d6AmVBJEU/MUFDsKggdj+PPaOYaePHIOn7+GXNXP3mqb
	 /vL/crM9iPt9vsQIV+YnYxRowdG2j3cK2xkkfHIxA2AL5Sp7BDRq0WV0LYvrp1ZFJiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135616;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=WSusl5792GZP9GHF0XW43mj40nvpHpXKFvSJktndXsA=;
	b=uCrIHO7XosC1terXR0iMVjJ9/VabyWrEGCTgO5en+ozFhWygSR11W5NKgjodfkAk4N7N
	 8HUw0K6C9IfcbA810ntBc9qDGQtObvmg6+mYV7oKlKmb+mb2w7kG8+jZQLpbM4Oj+raaB
	 D97PMWCvrvQ4pn99CsIH1+cH1YI2FYZu8DPqTiP/WCVjfLDMPWZOTcZchFq8Y/NIuxjEE
	 4DQmDgYa/zCBUPvGW3IZBgn01Y6g/zvLIx58USNangryBYdB4LfiIuOzYANYlm6jWvF3q
	 fB2P1cYSPsS1Kk3kXQv1nCpms9tjG/Jz1GMIcwLErKjy9iosBx70K6YFqpWa9j46mGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="DTjdwW/n";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AE6606A336
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 14:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AE6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DTjdwW/n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796135614;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WSusl5792GZP9GHF0XW43mj40nvpHpXKFvSJktndXsA=;
	b=DTjdwW/npNu0HZWmw9IoKXpokk+HWYPwyTwFKq5YdP9EGVx6D/sBLIu3ZQmxZhrI6Qz1PA
	8yDEhEwROiflTE3XtSjet07nTky9UmsK4fbl3Rqb0fW5J6DSgBuxKn6+bUaWuMs2+vRD9S
	l2G9ZpyQfaZxBa1dqZtvhkAYk67SCpw=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-604-Cv_g5_WqPc2WsR9ZPP1tyA-1; Tue, 1 Dec 2026 14:33:31 +0000
X-MC-Unique: Cv_g5_WqPc2WsR9ZPP1tyA-1
X-Mimecast-MFC-AGG-ID: Cv_g5_WqPc2WsR9ZPP1tyA_1796135610
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso3500968f8f.0
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 06:33:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135610; x=1796740410;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WSusl5792GZP9GHF0XW43mj40nvpHpXKFvSJktndXsA=;
        b=UzPKF/Di72mIaJyk7cfres7x5S68f7QhbisRxK/MY0VkMJyLB9XxEnq0EZxyoxSHjH
         3YXljZK2lwEUTXHopn39g7PX2RmLV+1uwYRRv6FINcAU49lSi6/jDNOx+9f6Nk8juKr/
         0hpEvWA1wrUE0x6vFoI5PaDNkAjQZiBoEYwQl9qfcraN/rYvQPyEVzIWobzKUxgVcQb8
         sY6RcNAll+vix9l2XnAEOXSFD0HMgqhmJwxD/24UA2e4kII8S7lRVENgV1xBhXGB0uSp
         aMo36kSx1tQx6zKn2BJ2SNZt9+Et3Gd59kHmHhUZA1Z5HgRupRbutQlZfmVK+SYJDYZU
         2Nig==
X-Gm-Message-State: APuU4Z9WO98XBe2EckLtpMcJm4ocbRejjx/3Rm3Z4ZWU71S7OReu0PSE
	PFxd1/2/9iWxgFpSNyrQQQmbcg7hEZrn4Jkt9T8HZtMz8z20opIu2GEo4yuOaSsaz/9hAnPiFNq
	xIBx68zTyAxLy/WaGLXyrG7shN5OWIudAM/M6nTAjERLogCkbk4yet9ebOnrGDDKG59As
X-Gm-Gg: AZFdTZd/dr57hr5GciZ/KEixvtFuQHN+LlLEV8b0bwlDaPcy1C5kIjaqlmt+2ORgxOQ
	YkIQYbDr9EV2ishiPvoTmv2ZwXSUzdDpbozVu6pdpa+k9Hc8s5WJqHn/c8IcNMw8c0f5qVsGNPq
	bZZhJu1mYF1NNY8w57P+buiqqpLrl9KiPJaicFSdydW3qAr1Zfc5P0ri008YfQixr/rlwpHaJYV
	W++SlSLUvFPwqUIKUmJLDQQRPYFjJHbe7aU/is0lkm5SYCXJja/dhLm2+2dXED6uPvtYbrTyCOx
	/FoYdGb3UEziMFeMujaAsbITorOD0pjbWmwZ9Gh5m2F6786Ao50CgGvfAp4QkybY9b9nR7gI//L
	RxtqssNIo6G0R8tcHJu7v8liGJ30niEAdFeEa3Cvon8krdUKfxzmT4+i+aZZgguRrGlbVJB0hTa
	wjNFMidufN+9TicA==
X-Received: by 2002:a5d:574e:0:b0:4a4:f208:6a4c with SMTP id ffacd0b85a97d-4abb41f4dbbmr56608773f8f.43.1796135609534;
        Tue, 01 Dec 2026 06:33:29 -0800 (PST)
X-Received: by 2002:a5d:574e:0:b0:4a4:f208:6a4c with SMTP id ffacd0b85a97d-4abb41f4dbbmr56608722f8f.43.1796135608910;
        Tue, 01 Dec 2026 06:33:28 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm69992877f8f.49.2026.12.01.06.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:33:27 -0800 (PST)
Date: Tue, 1 Dec 2026 15:33:23 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Ren Wei <weir@nebusec.ai>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	bobbyeshleman@meta.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	arseny.krasnov@kaspersky.com, vega@nebusec.ai, caoruide123@gmail.com
Subject: Re: [PATCH net 2/2] vsock/test: add stream MSG_WAITALL receive
 timeout test
Message-ID: <aw6_0ABpilOjBAYx@sgarzare-redhat>
References: <cover.1795587333.git.caoruide123@gmail.com>
 <503c1d5538f5b41f8eda756f5ea4491f0bd44518.1795591531.git.caoruide123@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <503c1d5538f5b41f8eda756f5ea4491f0bd44518.1795591531.git.caoruide123@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XOOr72M46acoUxCd6x50HESO7t6Q0B2fCgf0Qp6qOQ0_1796135610
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Nov 27, 2026 at 01:19:14PM +0800, Ren Wei wrote:
> From: Ruide Cao <caoruide123@gmail.com>
> 
> test_seqpacket_timeout covers SOCK_SEQPACKET with SO_RCVTIMEO, but there
> is no SOCK_STREAM test for a cumulative receive timeout across partial
> reads.
> 
> Have the peer drip-feed one byte every 0.8s while the client issues
> recv(MSG_WAITALL) with a 1s SO_RCVTIMEO. Without the timeout being
> preserved, the wait budget is restarted after each byte and the recv
> completes after several intervals. With the fix, the call must return
> around the original timeout, either with EAGAIN or with a partial read
> shorter than the MSG_WAITALL request.
> 
> Keep the data socket open until both sides confirm: the client writes
> WAITDONE after recv returns, the server finishes sending all six bytes
> and acknowledges, and only then is the socket closed. Failure paths
> complete the same handshake so the server does not hang.
> 
> Signed-off-by: Ruide Cao <caoruide123@gmail.com>
> Signed-off-by: Ren Wei <weir@nebusec.ai>
> ---
>  tools/testing/vsock/vsock_test.c | 112 +++++++++++++++++++++++++++++++
>  1 file changed, 112 insertions(+)
> 
> diff --git a/tools/testing/vsock/vsock_test.c b/tools/testing/vsock/vsock_test.c
> index 10b9074fb87f..868792f7729c 100644
> --- a/tools/testing/vsock/vsock_test.c
> +++ b/tools/testing/vsock/vsock_test.c
> @@ -662,6 +662,113 @@ static void test_seqpacket_timeout_server(const struct test_opts *opts)
>  	close(fd);
>  }
>  
> +#define STREAM_RCVTIMEO_DRIP_BYTES	6
> +#define STREAM_RCVTIMEO_DRIP_USEC	800000 /* 0.8s, inside the 1s timeout */
> +
> +/* Keep the data socket open until both sides confirm. The client
> + * writes WAITDONE when recv() returns, but must not close until the
> + * server has finished drip-feeding all 6 bytes and acknowledged;
> + * otherwise later sends hit EPIPE. Failure paths complete the same
> + * handshake so the server is not left in control_expectln("WAITDONE").
> + */
> +static void test_stream_timeout_waitall_done(int fd)

why we need this function? Can we inline those since this is called in a 
single point.

> +{
> +	control_writeln("WAITDONE");

Why we need this sync point (i.e. WAITDONE)?

> +	control_expectln("SRVDONE");
> +	close(fd);
> +}
> +
> +static void test_stream_timeout_waitall_client(const struct test_opts *opts)
> +{
> +	char buf[STREAM_RCVTIMEO_DRIP_BYTES];
> +	time_t read_enter_ns;
> +	struct timeval tv;
> +	time_t read_ns;
> +	int failed = 0;
> +	ssize_t n;
> +	int fd;
> +
> +	fd = vsock_stream_connect(opts->peer_cid, opts->peer_port);
> +	if (fd < 0) {
> +		perror("connect");
> +		exit(EXIT_FAILURE);
> +	}
> +
> +	tv.tv_sec = RCVTIMEO_TIMEOUT_SEC;
> +	tv.tv_usec = 0;
> +
> +	setsockopt_timeval_check(fd, SOL_SOCKET, SO_RCVTIMEO, tv,
> +				 "setsockopt(SO_RCVTIMEO)");
> +
> +	/* Enter recv() before the peer starts drip-feeding, so the first
> +	 * byte cannot already be queued.
> +	 */
> +	control_writeln("CLNSENT");
> +
> +	read_enter_ns = current_nsec();
> +	n = recv(fd, buf, sizeof(buf), MSG_WAITALL);
> +	read_ns = current_nsec() - read_enter_ns;
> +
> +	/* Unfixed kernels restart the full SO_RCVTIMEO after each partial
> +	 * read, so this recv() returns 6 bytes after ~4.8s. A cumulative
> +	 * 1s timeout returns much sooner; use 2s as the cap so the two
> +	 * outcomes cannot be confused.
> +	 */
> +	if (read_ns >= 2ULL * NSEC_PER_SEC * RCVTIMEO_TIMEOUT_SEC) {
> +		fprintf(stderr,
> +			"recv(MSG_WAITALL) exceeded SO_RCVTIMEO, %lu ns\n",
> +			read_ns);
> +		failed = 1;
> +	}
> +
> +	if (n == sizeof(buf)) {
> +		fprintf(stderr,
> +			"recv(MSG_WAITALL) completed under drip-feed\n");
> +		failed = 1;
> +	}
> +
> +	if (n < 0 && errno != EAGAIN) {
> +		perror("EAGAIN expected");
> +		failed = 1;
> +	}
> +
> +	if (n == 0) {
> +		fprintf(stderr, "unexpected EOF on recv(MSG_WAITALL)\n");
> +		failed = 1;
> +	}
> +
> +	test_stream_timeout_waitall_done(fd);
> +	if (failed)
> +		exit(EXIT_FAILURE);
> +}
> +
> +static void test_stream_timeout_waitall_server(const struct test_opts *opts)
> +{
> +	int fd;
> +	int i;
> +
> +	fd = vsock_stream_accept(VMADDR_CID_ANY, opts->peer_port, NULL);
> +	if (fd < 0) {
> +		perror("accept");
> +		exit(EXIT_FAILURE);
> +	}
> +
> +	control_expectln("CLNSENT");
> +
> +	/* Drip-feed all 6 bytes even after the client times out, so an
> +	 * unfixed kernel still collects a full 6-byte recv and fails.
> +	 * The client keeps the data socket open until SRVDONE.
> +	 */
> +	for (i = 0; i < STREAM_RCVTIMEO_DRIP_BYTES; i++) {
> +		timeout_usleep(STREAM_RCVTIMEO_DRIP_USEC);
> +		send_byte(fd, 1, 0);
> +	}
> +
> +	control_expectln("WAITDONE");
> +	control_writeln("SRVDONE");
> +	close(fd);
> +}
> +
>  static void test_seqpacket_bigmsg_client(const struct test_opts *opts)
>  {
>  	unsigned long long sock_buf_size;
> @@ -2739,6 +2846,11 @@ static struct test_case test_cases[] = {
>  		.run_client = test_seqpacket_timeout_client,
>  		.run_server = test_seqpacket_timeout_server,
>  	},
> +	{
> +		.name = "SOCK_STREAM MSG_WAITALL timeout",
> +		.run_client = test_stream_timeout_waitall_client,
> +		.run_server = test_stream_timeout_waitall_server,
> +	},

Please add new test at the bottom, we used id to skip them, so we should 
not put tests in the middle (I need to add a comment about that in the 
code).

Thanks,
Stefano

>  	{
>  		.name = "SOCK_SEQPACKET invalid receive buffer",
>  		.run_client = test_seqpacket_invalid_rec_buffer_client,
> -- 
> 2.47.3
> 
