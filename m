Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409329;
	b=wxlVcwLD2MQ7gznLY7H2MfjFGvX9Ft/Ua/G4V+HgAtXGmFteoS2VPpOEp2BFSH0QsTVI
	 k+cPgpGoRc1ZjHMnrww+9jQd0zrTIQ0wJTC0pc88//F9I1hzXy3NAs1QDuf2ixII/F7ig
	 VPt7JzJf76o+xtfY9NuOT96EeFdDUyiRi2dTluuK8W3e2qPGpSt6HF2dduow/NviBlOt3
	 wC4tFTZgH3UJYy0twqLxU4pPyj8sG5Q7x/fngeCNPTEhn5AhYhsORkc7hHYIBZVFah58W
	 c+OQ6tqk36Ka3WmsSmmMIAOKezuC3uFZYMYaXPfq/OTKCb65YnV4u4UJAQqxEMLZ5UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409329;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
	b=Cx+zFq9T7A2s0r5Uj+C+qVH40iOzpD3pbglVIBUhI/g+W0oJLGxOqBXRQ5HrfFN0FVKi
	 dMm+hZC9dMrf84Of3CrcSWN/yZ8seeWlXHDzhaOdRSxQTEwfxcU6dP51+/B7jL3lK82Mw
	 3NKIz+wp37zfa/U3iXij1wk8L1zzvF5BNNwr1nYO0SXjB07zzyVuLJsz+QwOh3CmrNigv
	 RMeSSDxY/V6y0NCXZe0xTDZlUAnnCrrrty8jGQQO2WQnANuUO6OBbLvBhJX5oNar6rClB
	 tb8UH7u2KDDDpcx8kRujh537zItWe9Cfd14bCDlyDa5PMV5CBJS1OcqDTSa94kKnWfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T2aKXcHZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF178606A324
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 08:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF178606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T2aKXcHZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409328;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
	b=T2aKXcHZcMEnnt7JqH0fEXn+LfsrEiwbooOIz9F4dWjRYCnnAllI+d/QfHqRpxYQSldh1y
	XsbicIIta7Hzoj8sx/PuOKRuTmgAvZZIp+sratm0NQjnMw5Zy4yb+JqGZ+gzgzMr2EvWfe
	g7q1M2hbKp3e0Ezbnw8kvi7+MS9jY5U=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-306-xIyhuHEAPmWx7hfjWcgl8w-1; Wed, 16 Dec 2026 08:22:05 +0000
X-MC-Unique: xIyhuHEAPmWx7hfjWcgl8w-1
X-Mimecast-MFC-AGG-ID: xIyhuHEAPmWx7hfjWcgl8w_1797409325
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc2948c6a1so11310275e9.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 00:22:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409324; x=1798014124;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+SSu4AukLXvBy206y3M48JmSIYjDjrDjA7PY9kvCOU=;
        b=csHf0rCxKt2YNUs1DKtXljuzXnW1anjXhcavok1DgpwqeqHW7RKAcszPgdrQ+LDZTY
         0byiFKYrj8gcP1jYK2L2RyZSoTE7xy7k8Byhe8h1r3gSABhtz6weIEJg80TOzv2trp8i
         62GRVGSi5isSERKEgvUPkBOgL44rt+7tvN2j6p1AULN4LjeMmZLy0wWnznrb4FABZHyx
         3zaBMpD0oQKAnq/xTBgLj6STFsIqOtKSc7q2aTDLqcxFyQYnGlkuXT/2sKl7IWkxrZnP
         0+Nx2/k3aIGgfTdSIrbDjPooP7UlBUhSqLxROK1/IfE0J4S61oufwUI9hB5KmeML2oBo
         3glA==
X-Forwarded-Encrypted: i=1; AL+hErHF5zm+H6lSlt6t6f7Loyn+o7k28+t2JFQ089KKCo6KzvkbVS7dHeo6GN9D8Kg3tdLi5ZK1sIJNHwnMKalIFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uErYaUnWKZLecmPeXb3yBmZ5z6VHJ/4lkJf7BZ5P2wSkHsoiAT4
	6KLTqFp7e7V9CvBE2hOIYPRG6rmBhd5r/iusU0YXItGxxJUxCUk2jC1/tFB/U5OpE5fK6kUo93K
	eQhsv4hqvpfO9utb21TsblhvRCWyg7+1JAFFdULuVozXGJnkVLsoWUSWhlx8kTa9DPZP9
X-Gm-Gg: AZFdTZduAfKzCxlgE+HOT+gd3Yt0tdN2CmhfujcMVqkp0bZtzC4nVjYqCXNepvkb7xc
	5ellsUHA0xECkPlEY2wzuqb+u87k/eftDip39cJHuC5Yga+daFlvfmaQTHkOirD4nupfi3QktFS
	Y9ccBjFWRbrgd6Fb/hHVgMCejtusuN5JDGis6R5nlWLU30yxXT6TO1Ch6Pt64Hmq96oiLLOvhUw
	Agvn41Ppsbza3/LsFMLOl23Ilwy8v4QP4dVN+46CVcFrqoOFBZdDxcqmXhyqaYJlyZkClj56l+b
	ZfCHKHocg9yEIMJAIpdxc4LIZ5tbE8KFnC7zPSwpba/+W1vetl5tVAfT2C7G1xaz43Cdbr3NUVv
	oMMA3Ydw7vmwu4UTxY7EPtQiPeLObYfE3b6V06KAsx30h1NfGvJeOiChaxBXp
X-Received: by 2002:a05:600c:19c6:b0:4bd:81b8:d7ea with SMTP id 5b1f17b1804b1-4bd92e614b7mr33149875e9.27.1797409324584;
        Wed, 16 Dec 2026 00:22:04 -0800 (PST)
X-Received: by 2002:a05:600c:19c6:b0:4bd:81b8:d7ea with SMTP id 5b1f17b1804b1-4bd92e614b7mr33149315e9.27.1797409324084;
        Wed, 16 Dec 2026 00:22:04 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286ea0fsm20312375e9.1.2026.12.16.00.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:22:02 -0800 (PST)
Date: Wed, 16 Dec 2026 09:21:59 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/4] selftests/vsock: parametrize
 __test_loopback_two_netns()
Message-ID: <ayJKHp77tMfTiF3q@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-2-c9a98e4aeb34@rbox.co>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RHEjuda9CjwUTb0Jc2ivaZz1e-5-u-MnQ6O7Tt9V0EI_1797409325
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Tue, Dec 15, 2026 at 04:58:49PM +0100, Michal Luczaj wrote:
>Run socat with a caller-supplied socket type rather than the default
>SOCK_STREAM.
>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> tools/testing/selftests/vsock/vmtest.sh | 21 ++++++++++++++++++---
> 1 file changed, 18 insertions(+), 3 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

